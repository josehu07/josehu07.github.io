#!/bin/zsh
#set -e  # not doing -e as some 'source' could return non-zero


##
# Usage:
#
# First, ensure that zsh and vim are there. Switch default shell to zsh.
# 
#   which zsh
#   which vim
#   chsh -s $(which zsh)
# 
# Logout and log back in to ensure we are now using zsh.
# 
#   # select 0 if menu appears
#   echo $SHELL
# 
# Then, fetch this script and run it ('-y' for non-interactive mode).
# 
#   ./auto-setup.zsh [-y]
#   
# Hit enter to continue whenever entering a new section, or Ctrl-C to kill if
# anything goes wrong.
# 
# After all done, log out and log back in. Should be all set!
##


# helper functions
non_interactive=false

function section_header {
    local section="$1"
    print
    print -P "%F{blue}╭${(l:40::─:):-}%f"
    print -P "%F{blue}│%f %B$section%b"
    print -P "%F{blue}╰${(l:40::─:):-}%f"
    if [[ $non_interactive != true ]]; then
        print -Pn "%F{magenta}Start section?%f [Enter] "
        read response
    fi
}

function separator {
    print
    print -P "%F{$1}${(l:60::━:):-}%f"
}

function detect_os {
    case "$(uname -s)" in
        Darwin) echo macos ;;
        Linux)
            local id=""
            [[ -r /etc/os-release ]] && id="$(. /etc/os-release && echo "$ID")"
            case "$id" in
                ubuntu) echo ubuntu ;;
                amzn)   echo amazonlinux ;;
                *)      echo "unknown" ;;
            esac
            ;;
        *) echo "unknown" ;;
    esac
}

function print_detected {
    local machine=personal
    command -v mwinit >/dev/null 2>&1 && machine=corporate
    print -P "%F{green}Detected: OS=%f$(detect_os)%F{green}, machine=%f$machine"
}

function reload_zshrc {
    source .zshrc
}

function append_to_file {
    local file="$1"
    local line="$2"
    echo $line >> $file
}

function add_zsh_plugin {
    local plugin="$1"
    sed -i "s/^plugins=(\(.*\))/plugins=(\1 $plugin)/g" .zshrc
}


# ensure in user home directory
cd $HOME

# check if running in non-interactive mode
for arg in "$@"; do
    if [[ $arg == "-y" ]]; then
        echo "Running non-interactively, breakpoints will be skipped."
        non_interactive=true
    fi
done

# check that we are now in zsh
if [[ -n $SHELL ]] && [[ "$(basename $SHELL)" != "zsh" ]]; then
    echo "ERROR: SHELL variable not set or not using zsh!"
    echo
    echo "Please do:"
    echo "  chsh -s \$(which zsh)"
    echo "  # log out and log back in, select 0 if menu appears"
    echo "  echo \$SHELL"
    echo
    exit 1
fi

print_detected


# apt installs
section_header "apt-installs"
sudo apt -y update
sudo apt -y upgrade
sudo apt -y install build-essential \
                    git \
                    cmake \
                    curl \
                    vim \
                    htop \
                    tmux \
                    screen \
                    nodejs \
                    npm \
                    mailx
sudo apt -y autoremove
sudo apt -y autoclean

# oh-my-zsh (do this first)
section_header "oh-my-zsh"
rm -rf ./.oh-my-zsh/
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
reload_zshrc

# dev-update script
mkdir -p $HOME/.local/bin
wget https://josehu.com/assets/dev-env/dev-update -O $HOME/.local/bin/dev-update
chmod +x $HOME/.local/bin/dev-update

# turn off flow control
section_header "flow-control"
echo "Adding 'stty -ixon' to turn off flow control..."
append_to_file .zshrc ""
append_to_file .zshrc "# turn off flow control"
append_to_file .zshrc "stty -ixon"
reload_zshrc

# hush login
section_header "hushlogin"
echo "Touching '~/.hushlogin'..."
touch .hushlogin

# rex server
section_header "rex-server"
curl -fsSL https://pkgs.superlogical.com/rex/install.sh | sh

# starship theme
section_header "starship"
mkdir -p .local/bin
sh -c "$(curl -fsSL https://starship.rs/install.sh)" "" -y -b $HOME/.local/bin
eval "$(starship init zsh)"
mkdir -p .config/
rm -f .config/starship.toml
wget https://josehu.com/assets/dev-env/starship.toml -P .config/
append_to_file .zshrc ""
append_to_file .zshrc "# starship theme"
append_to_file .zshrc "eval \"\$(starship init zsh)\""
reload_zshrc

# zoxide jump
section_header "zoxide"
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
append_to_file .zshrc ""
append_to_file .zshrc "# zoxide"
append_to_file .zshrc "export PATH=\$PATH:\$HOME/.local/bin"
append_to_file .zshrc "eval \"\$(zoxide init zsh)\""
reload_zshrc

# zsh-syntax-highlighting
section_header "zsh-syntax-highlighting"
rm -rf ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting/
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
add_zsh_plugin "zsh-syntax-highlighting"
reload_zshrc

# zsh-autosuggestions
section_header "zsh-autosuggestions"
rm -rf ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions/
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
add_zsh_plugin "zsh-autosuggestions"
reload_zshrc

# colored-man-pages
section_header "colored-man-pages"
add_zsh_plugin "colored-man-pages"
reload_zshrc

# vim setup
section_header "vim"
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
rm -f .vimrc
wget https://josehu.com/assets/dev-env/vimrc-backup.txt -O .vimrc
vim -es -u .vimrc -i NONE -c "PlugInstall" -c "qa"

# tmux setup
section_header "tmux"
rm -f .tmux.conf
wget https://josehu.com/assets/dev-env/tmux.conf -O .tmux.conf
wget https://josehu.com/assets/dev-env/tmuxpopup -O .local/bin/tmuxpopup
chmod a+x ~/.local/bin/tmuxpopup
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
git clone -b v2.3.0 https://github.com/catppuccin/tmux ~/.tmux/plugins/catppuccin/tmux

# screen setup
section_header "screen"
rm -f .screenrc
wget https://josehu.com/assets/dev-env/screenrc.txt -O .screenrc

# rust toolchain
section_header "rust-toolchain"
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
append_to_file .zshrc ""
append_to_file .zshrc "# rust cargo"
append_to_file .zshrc ". \"\$HOME/.cargo/env\""
reload_zshrc
rustup update
rustup toolchain install nightly

# golang toolchain
section_header "go-toolchain"
git clone https://github.com/go-nv/goenv.git $HOME/.goenv
append_to_file .zshrc ""
append_to_file .zshrc "# goenv"
append_to_file .zshrc "export PATH=\$PATH:\$HOME/.goenv/bin:\$HOME/.goenv/shims"
reload_zshrc
goenv install latest
goenv global latest

# rexdiff
section_header "rexdiff"
GOPROXY=direct GIT_LFS_SKIP_SMUDGE=1 GOBIN="$HOME/.local/bin" go install github.com/rednafi/rexdiff/cmd/rexdiff@latest
rexdiff install
sudo mkdir -p /opt/homebrew/bin
sudo chown "$(id -u):$(id -g)" /opt/homebrew /opt/homebrew/bin
ln -s "$(command -v rexdiff)" /opt/homebrew/bin/rexdiff

# btop monitor
section_header "btop"
sudo apt -y install btop
mkdir -p .config/btop/
rm -f .config/btop/btop.conf
wget https://josehu.com/assets/dev-env/btop.conf -P .config/btop/

# fzf search
section_header "fzf-search"
git clone --depth 1 https://github.com/junegunn/fzf.git .fzf
.fzf/install --key-bindings --completion --no-update-rc
append_to_file .zshrc ""
append_to_file .zshrc "# fzf search"
append_to_file .zshrc "[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh"
append_to_file .zshrc "export FZF_DEFAULT_OPTS='--height 40% --layout reverse --border'"
reload_zshrc

# delta diff pager
section_header "delta-diff"
sudo apt -y install git-delta

# lstr tree
section_header "lstr"
git clone https://github.com/bgreenwell/lstr.git .lstr
cd .lstr
cargo install --path .
cd ..

# bat file viewer
section_header "bat"
sudo apt -y install bat
mkdir -p .config/bat/
rm -f .config/bat/config
wget https://josehu.com/assets/dev-env/bat-config.txt -O .config/bat/config

# global gitconfig
section_header "gitconfig"
rm -f .gitconfig
wget https://josehu.com/assets/dev-env/gitconfig.txt -O .gitconfig

# python uv
section_header "python-uv"
curl -LsSf https://astral.sh/uv/install.sh | sh

# claude code
section_header "claude-code"
curl -fsSL https://claude.ai/install.sh | bash
claude install
wget https://josehu.com/assets/dev-env/claude-code/settings.json -O ~/.claude/settings.json

# openai codex
section_header "openai-codex"
curl -fsSL https://chatgpt.com/codex/install.sh | sh
wget https://josehu.com/assets/dev-env/openai-codex/config.toml -O ~/.codex/config.toml

# antigravity cli
section_header "antigravity-cli"
curl -fsSL https://antigravity.google/cli/install.sh | bash
wget https://josehu.com/assets/dev-env/antigravity-cli/settings.json -O ~/.antigravity/settings.json

# agent cd helpers
section_header "agent-cd-helpers"
append_to_file .zshrc ""
cat >> .zshrc << 'EOF'
# agent repo cd alias helper
#   given: alias fo='maybe_cd_agent "foo arg1"'
#   then: fo arg2 => cd $AGENT_REPO && foo arg1 arg2
#         fo nocd arg2 => foo arg1 arg2
#         fo arg2 nocd => cd $AGENT_REPO && foo arg1 arg2 nocd
AGENT_REPO="$HOME/agent"
maybe_cd_agent() {
  local -a cmd=(${=1}); shift
  if [[ $1 == nocd ]]; then
    shift
  else
    cd -- "$AGENT_REPO" || return
  fi
  $cmd "$@"
}

# claude aliases
alias claudecd='maybe_cd_agent "claude --dangerously-skip-permissions"'
alias clauders='maybe_cd_agent "claude --dangerously-skip-permissions --resume"'
alias claudefk='maybe_cd_agent "claude --dangerously-skip-permissions --fork-session --resume"'

# codex aliases
alias codexcd='maybe_cd_agent "codex --yolo"'
alias codexrs='maybe_cd_agent "codex --yolo resume"'
alias codexfk='maybe_cd_agent "codex --yolo fork"'
EOF
reload_zshrc

# rtk filter
section_header "rtk"
curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
rtk init --global --auto-patch

# auto tmux (last step, comment out if you want it)
# section_header "auto-tmux"
# echo "Last step: auto start tmux on login in '.zshrc'..."
# append_to_file .zshrc ""
# append_to_file .zshrc "# auto tmux (keep at the bottom of .zshrc)"
# append_to_file .zshrc "test -z \"\$TMUX\" && (tmux attach || tmux new-session -c \"\$HOME\")"

separator green
print -P "%F{green}✔ Setup completed.%f Log out and log back in."
