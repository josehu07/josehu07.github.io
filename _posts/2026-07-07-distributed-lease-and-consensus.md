---
layout: post
title: "Distributed Lease 101 and How To Localize Linearizable Reads"
date: 2026-07-07 04:41:07
author: Guanzhou Hu
categories: Technical
enable_math: "enable"
---

Leases are a powerful and widely-used primitive in distributed systems, but what are they really? Let's learn how leases work and, through a pleasant journey, learn how to apply leases to optimize linearizable consensus reads. We will derive the Bodega protocol at the end -- the state-of-the-art protocol that allows linearizable read at any client-nearest replica (anywhere) with minimal write interruption (anytime).

## Lease, and What to Expect?

A *lease* is a directional, time-bounded, refreshable promise: one node (the *grantor*) promises another (the *grantee*) that it will uphold some rule until expiry.

Let's walk through how leases work, and how to apply leases to optimize wide-area linearizable read on a replicated consensus cluster:

1. **One-to-one** -- the primitive: a safe promise between two nodes.
2. **Lease manager** -- one node distributes a promise out to many.
3. **Leader Leases** -- everyone leases the leader, producing a stable leader who can local read.
4. **Quorum Leases** -- everyone leases a subset of local readers in the absence of writes.
5. **Roster Leases** -- everyone exchanges leases on the roster: a free side-channel agreement.
6. **Bodega protocol** -- co-designs roster leases with consensus: read anywhere, anytime.

For a better version of this walkthrough, visit [https://bodega-consensus.com](https://bodega-consensus.com). Prefer hands-on exploration? Try our [distributed lease simulator playground](https://bodega-consensus.com/sim).

## 01. Standard One-to-One Leasing (one-to-one)

The simplest case is one grantor making a promise to one grantee.

One *invariant* must always hold: the grantor expires the lease no earlier than the grantee does. This way, the grantee never trusts a lease that the grantor has already dropped.

Leases only assume *bounded clock drift* between the two sides, i.e., their clocks tick at rates that differ by no more than `t_Δ`.

How do we maintain the invariant without synchronized clocks? Through messages, in two phases:

1. **Guard** (once). The first message can take arbitrarily long to arrive, so the grantee only accepts the first renewal within a self-imposed guard window. This lets the grantor bound the expiry before hearing any reply.
2. **Renew** (steady state). The lease starts at the first renewal, if it arrives before the guard expires. After that, the grantor keeps the lease alive by renewing at intervals shorter than the timeout.

Example -- Lease established and kept alive:

![Lease established and kept alive](/assets/img/lease-101-one-to-one-success.gif)

Example -- Guard msg/reply missing, not established:

![Guard msg/reply missing, not established](/assets/img/lease-101-one-to-one-guard-reply-lost.gif)

A lease ends either when the grantor proactively *revokes* it, or when renewals stop arriving before expiry. Expiration is what lets leases tolerate failures.

Example -- Proactively revoked by grantor:

![Proactively revoked by grantor](/assets/img/lease-101-one-to-one-revoked.gif)

Example -- Failure on the link, lease expires:

![Failure on the link, lease expires](/assets/img/lease-101-one-to-one-renew-replies-lost.gif)

Notice how the grantor adjusts its timer: when sending a renewal, it pessimistically *extends* its expiry in case the reply never comes back; when the reply arrives, it *tightens* the expiry back to match the confirmed receipt.

## 02. The Lease Manager Pattern (one-to-many)

A common way to use this primitive in a distributed system is through a dedicated *lease manager*, which holds the authority to grant leases and hands them out to nodes upon request. Each grant is an independent instance of the one-to-one primitive.

Example -- Manager hands grants to 1,2 then 2,3:

![Manager hands grants to 1,2 then 2,3](/assets/img/lease-101-lease-manager-handover.gif)

Distributed lock managers are a typical example of this pattern. But how can leases help with consensus?

## 03. Classic Leader Leases (all-to-one)

Every node acts as a grantor and leases the node it believes is the leader (possibly itself). Once a *majority* of nodes make that promise to the same node, it becomes a cluster-wide guarantee.

The primitive stays the same; only the pattern changes. Each node grants to the latest leader it knows of, after revoking any previous lease. A leader holding grants from a majority (`⌈n/2⌉`, counting its own) is provably the only such leader, called the **stable leader**.

This is because any two majorities overlap in at least one node, and that node never promises to two leaders at once.

Example -- Every node leases their believed leader:

![Every node leases their believed leader](/assets/img/lease-101-leader-leases.gif)

The stable leader knows every latest commit, so it can serve reads directly from its local state. A linearizable read then needs only a local check instead of a round trip to a quorum.

However, only the leader gets this benefit, not the other replicas that clients may be closer to. It is still a big improvement over regular consensus reads, which always need a quorum, but it doesn't take full advantage of where the clients are.

- **Pro:** Leases stay off the critical path of consensus, so writes never interrupt stable leadership.
- **Con:** Leases protect leadership only, so only the stable leader can read locally.

## 04. Quorum Read Leases (all-to-many)

Having only one local reader is limiting. Quorum leases instead give the privilege to a *chosen subset* of nodes, picked per object, so that the nodes reading an object most often can serve those reads locally [^1].

The promise is of a different kind here. Instead of “you are the leader”, a **read lease** says “I won't accept writes to this object without notifying you and revoking first”. A grantee can read locally once it holds grants from a majority ∧ its latest known write is committed; it then returns that write's value.

Example -- A chosen subset of nodes hold read leases:

![A chosen subset of nodes hold read leases](/assets/img/lease-101-quorum-leases.gif)

What happens when a write comes in? Lease revocation is folded into the write's accept messages. A write needs a majority quorum anyway; we additionally require all grantees to be in it, so that their ordinary accept replies *double as* the revocation notification, with no extra round trip.

The downside of read leases is that any write to a leased object *disrupts* its local reads: the leases are torn down and must be re-established, and reads are slower in the meantime.

Example -- Write folds lease logic and disrupts read leases:

![Write folds lease logic and disrupts read leases](/assets/img/lease-101-quorum-leases-write-disruption.gif)

- **Pro:** A configurable subset of nodes can read locally, taking advantage of read locality.
- **Con:** Lease logic is coupled with consensus, and any write disrupts local reads.

## 05. Roster Leases: New, Simple, and Powerful (all-to-all)

The last pattern is simple but powerful. It decouples *who takes part* in leasing from *what a lease protects*. Everyone takes part: nodes exchange leases in an **all-to-all** pattern, via logical messages [^2].

What the leases protect is a small piece of cluster metadata called the **roster**: who the leader is ∧ who the *responders* (i.e., local readers) are for each object. A roster is tagged with a ballot number, as `⟨bal, ros⟩`.

A lease now says “we agree on the roster”. Every node is both a grantor and a grantee, running the primitive with every peer. Once a node holds grants from a majority (`⌈n/2⌉`), that majority agrees on its `⟨bal, ros⟩`, so at most one such **stable roster** can exist. This is the precondition for local reads *anywhere*.

Since the promise is about metadata, writes don't disrupt it. Reads can thus be local *anytime*, not only when there are no writes.

Example -- All-to-all leasing on a roster metadata:

![All-to-all leasing on a roster metadata](/assets/img/lease-101-roster-leases.gif)

This decoupling keeps the pros of both earlier patterns without their cons. But roster leases are only half the story; the other half is how to integrate them with consensus smoothly. That co-design is Bodega.

## 06. Bodega: Roster Leases and Consensus Co-designed

Bodega designs the consensus protocol around the roster. A responder serves a read locally if it holds grants from a majority ∧ it is a responder in the current roster ∧ its latest known write is committed. A write must gather accepts from the responders, and then broadcasts commit notifications.

Reads stay local even during writes. The leases also add almost no traffic, as they *piggyback on the heartbeats* that consensus replicas already exchange.

Two more details keep local reads correct and efficient:

1. When the latest slot is not yet committed: instead of rejecting the read, Bodega **optimistically holds** it on that slot and replies as soon as the slot's commit notification arrives. The wait is bounded and usually short, and this is the best one can do.
2. When a newly-joined responder's consensus log is not *up-to-date*: each initial lease message carries the grantor's highest accepted slot, and the responder starts serving local reads only after its log has caught up to that point.

| Trait | First seen in |
| --- | --- |
| Assumes only bounded clock drift | One-to-one |
| Tolerates failures through expiry | One-to-one |
| Leases on roles, off the critical path (anytime) | Leader Leases |
| Configurable set of local readers (anywhere) | Quorum Leases |
| Decoupled leasing and consensus (anywhere, anytime) | **Roster Leases** |
| Optimistic holding and other optimizations (co-design) | **Bodega** |

## References

[^1]: [https://dl.acm.org/doi/10.1145/2670979.2671001](https://dl.acm.org/doi/10.1145/2670979.2671001)
[^2]: [https://www.usenix.org/conference/osdi26/presentation/hu-guanzhou](https://www.usenix.org/conference/osdi26/presentation/hu-guanzhou)
