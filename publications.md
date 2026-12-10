---
layout: main
title: "Publications"
permalink: /publications.html
---

<p class="navigation-bar">
  <a href="/index.html">About</a>&nbsp;|&nbsp;
  <b>Publications</b>&nbsp;|&nbsp;
  <a href="/blogs.html">Blogs</a>&nbsp;|&nbsp;
  <a href="/notes.html">Notes</a>
</p>

# Publications

I was fortunate to be advised by [Prof. Andrea Arpaci-Dusseau](http://pages.cs.wisc.edu/~dusseau/) and [Prof. Remzi Arpaci-Dusseau](http://pages.cs.wisc.edu/~remzi/) (great advisors!) during my Ph.D., working on distributed systems and algorithms, operating systems, and cloud storage infrastructure. My dissertation modernizes consensus protocols for replicated, fault-tolerant cloud services. I also studied file systems and kernel storage stack technologies for new hardware such as persistent memory.

I had a great internship experience at Amazon Web Services supervised by [James Bornholt](https://jamesbornholt.com/) and [Andy Warfield](https://www.cs.ubc.ca/~andy/), doing a cool cloud storage project for AI workloads. I now work as a full-time Applied Scientist at Amazon S3 with a focus on vector storage and semantic search services, and formal reasoning techniques.

I worked in the awesome group led by [Prof. Harry Xu](http://web.cs.ucla.edu/~harryxu/) as a summer research intern on scaling and accelerating graph neural networks computation using serverless computing.

I learned a lot from [Prof. Shu Yin](https://sist.shanghaitech.edu.cn/yinshu_en/main.htm) during my undergraduate study on optimizing file system data organization for inherently-structured workloads.

### Dissertation

<table class="pub-list">
  <tr>
    <td class="conf-year">Wisc 2025</td>
    <td>
        <b>Cloud Consensus Protocols with Optimistic Connectivity</b><br/>
        <u>Guanzhou Hu</u>, Computer Sciences at UW-Madison<br/>
        <a class="btn-proquest" href="https://www.proquest.com/pqdtglobal/docview/3228170052/88AE373E5C5744E7PQ" target="_blank"><img class="pub-btn-small" src="/assets/img/proquest-button.svg" /> ProQuest</a>
        <a class="btn-pdf" href="/assets/file/Dissertation.pdf" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-slides" href="/assets/file/Dissertation-slides.pdf" target="_blank"><img class="pub-btn-small" src="/assets/img/slides-button.svg" /> Slides</a>
    </td>
  </tr>
</table>

### Conferences

<table class="pub-list">
  <tr>
    <td class="conf-year">Submission</td>
    <td>
        <b>(title fuzzed) Replication Protocol For an Unaddressed Type of Workloads</b><br/>
        <u>Guanzhou Hu</u> et al.<br/>
        <a class="btn-usenix"><img class="pub-btn" src="/assets/img/usenix-button.svg" /> USENIX</a>
        <a class="btn-pdf"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">OSDI '26</td>
    <td>
        <b>Bodega: Localized Linearizable Reads at Anywhere and Anytime via Roster Leases</b><br/>
        <u>Guanzhou Hu</u>, Andrea Arpaci-Dusseau, Remzi Arpaci-Dusseau<br/>
        <a class="btn-usenix" href="https://www.usenix.org/conference/osdi26/presentation/hu-guanzhou" target="_blank"><img class="pub-btn" src="/assets/img/usenix-button.svg" /> USENIX</a>
        <a class="btn-pdf" href="https://www.usenix.org/system/files/osdi26-hu-guanzhou.pdf" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/josehu07/summerset" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
        <a class="btn-website" href="https://bodega-consensus.com" target="_blank"><img class="pub-btn" src="/assets/img/website-button.svg" /> Website</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">SIGMOD '26</td>
    <td>
        <b>Marlin: Efficient Coordination for Autoscaling Cloud DBMS</b><br/>
        Wenjie Hu, <u>Guanzhou Hu</u>, Mahesh Balakrishnan, Xiangyao Yu<br/>
        <a class="btn-acmdoi" href="https://dl.acm.org/doi/10.1145/3749173" target="_blank"><img class="pub-btn" src="/assets/img/acmdoi-button.svg" /> ACMLib</a>
        <a class="btn-pdf" href="https://dl.acm.org/doi/pdf/10.1145/3749173" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/CloudOLTP-UWM/Marlin/tree/sigmod26" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">FAST '23</td>
    <td>
        <b>MadFS: Per-File Virtualization for Userspace Persistent Memory Filesystems</b><br/>
        Shawn Zhong, Chenhao Ye, <u>Guanzhou Hu</u>, Suyan Qu, Andrea Arpaci-Dusseau, Remzi Arpaci-Dusseau, Michael Swift<br/>
        <a class="btn-usenix" href="https://www.usenix.org/conference/fast23/presentation/zhong" target="_blank"><img class="pub-btn" src="/assets/img/usenix-button.svg" /> USENIX</a>
        <a class="btn-pdf" href="https://www.usenix.org/system/files/fast23-zhong.pdf" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/WiscADSL/MadFS" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">OSDI '21</td>
    <td>
        <b>Dorylus: Affordable, Scalable, and Accurate GNN Training with Distributed CPU Servers and Serverless Threads</b><br/>
        John Thorpe, Yifan Qiao, Jonathan Eyolfson, Shen Teng, <u>Guanzhou Hu</u>, Zhihao Jia, Jinliang Wei, Keval Vora, Ravi Netravali, Miryung Kim, Guoqing Harry Xu<br/>
        <a class="btn-usenix" href="https://www.usenix.org/conference/osdi21/presentation/thorpe" target="_blank"><img class="pub-btn" src="/assets/img/usenix-button.svg" /> USENIX</a>
        <a class="btn-pdf" href="https://www.usenix.org/system/files/osdi21-thorpe.pdf" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/uclasystem/dorylus" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">FAST '21</td>
    <td>
        <b>The Storage Hierarchy is Not a Hierarchy: Optimizing Caching on Modern Storage Devices with Orthus</b><br/>
        Kan Wu, Zhihan Guo, <u>Guanzhou Hu</u>, Kaiwei Tu, Ramnatthan Alagappan, Rathijit Sen, Kwanghyun Park, Andrea C. Arpaci-Dusseau, Remzi H. Arpaci-Dusseau<br/>
        <a class="btn-usenix" href="https://www.usenix.org/conference/fast21/presentation/wu-kan" target="_blank"><img class="pub-btn" src="/assets/img/usenix-button.svg" /> USENIX</a>
        <a class="btn-pdf" href="https://files.usenix.org/s3fs-public/cdn/fast21-wu-kan.pdf" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/josehu07/nhc-demo" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">SC '20</td>
    <td>
        <b>BORA: A Bag Optimizer for Robotic Analysis</b><br/>
        Jian Zhang, Tao Xie, Yuzhuo Jing, Yanjie Song, <u>Guanzhou Hu</u>, Si Chen, Shu Yin<br/>
        <a class="btn-acmdoi" href="https://dl.acm.org/doi/abs/10.5555/3433701.3433716" target="_blank"><img class="pub-btn" src="/assets/img/acmdoi-button.svg" /> ACMLib</a>
    </td>
  </tr>
</table>

### Preprints

<table class="pub-list">
  <tr>
    <td class="conf-year">arXiv '25</td>
    <td>
        <b>Bodega: Serving Linearizable Reads Locally from Anywhere at Anytime via Roster Leases </b><br/>
        <u>Guanzhou Hu</u>, Andrea Arpaci-Dusseau, Remzi Arpaci-Dusseau<br/>
        <a class="btn-arxiv" href="https://arxiv.org/abs/2509.07158" target="_blank"><img class="pub-btn" src="/assets/img/arxiv-button.svg" /> arXiv</a>
        <a class="btn-pdf" href="https://arxiv.org/pdf/2509.07158" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/josehu07/summerset" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">arXiv '25</td>
    <td>
        <b>Crossword: Adaptive Consensus for Dynamic Data-Heavy Workloads</b><br/>
        <u>Guanzhou Hu</u>, Yiwei Chen, Andrea Arpaci-Dusseau, Remzi Arpaci-Dusseau<br/>
        <a class="btn-arxiv" href="https://arxiv.org/abs/2509.07157" target="_blank"><img class="pub-btn" src="/assets/img/arxiv-button.svg" /> arXiv</a>
        <a class="btn-pdf" href="https://arxiv.org/pdf/2509.07157" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/josehu07/summerset" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">arXiv '24</td>
    <td>
        <b>A Unified, Practical, and Understandable Model of Non-transactional Consistency Levels in Distributed Replication</b><br/>
        <u>Guanzhou Hu</u>, Andrea Arpaci-Dusseau, Remzi Arpaci-Dusseau<br/>
        <a class="btn-arxiv" href="https://arxiv.org/abs/2409.01576" target="_blank"><img class="pub-btn" src="/assets/img/arxiv-button.svg" /> arXiv</a>
        <a class="btn-pdf" href="https://arxiv.org/pdf/2409.01576" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/josehu07/jepsen.demo" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
  <tr>
    <td class="conf-year">arXiv '24</td>
    <td>
        <b>Foreactor: Exploiting Storage I/O Parallelism with Explicit Speculation</b><br/>
        <u>Guanzhou Hu</u>, Andrea Arpaci-Dusseau, Remzi Arpaci-Dusseau<br/>
        <a class="btn-arxiv" href="https://arxiv.org/abs/2409.01580" target="_blank"><img class="pub-btn" src="/assets/img/arxiv-button.svg" /> arXiv</a>
        <a class="btn-pdf" href="https://arxiv.org/pdf/2409.01580" target="_blank"><img class="pub-btn" src="/assets/img/pdf-button.svg" /> PDF</a>
        <a class="btn-github" href="https://github.com/josehu07/foreactor" target="_blank"><img class="pub-btn-small" src="/assets/img/github-button.svg" /> Code</a>
    </td>
  </tr>
</table>

### Patents

<table class="pub-list">
  <tr>
    <td class="conf-year">CN Patent</td>
    <td>
        <b>A Storage System Management Policy Based on Data Content Locality</b><br/>
        Shu Yin, <u>Guanzhou Hu</u><br/>
        Filed in June 2019. Patent number 201910499391.9
    </td>
  </tr>
</table>
