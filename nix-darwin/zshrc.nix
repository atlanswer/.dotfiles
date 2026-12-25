{ lib, pkgs, ... }:
let
  zshOpts = lib.mkOrder 500 ''
    ZSH_AUTOSUGGEST_MANUAL_REBIND=1
    typeset -g fzf_default_completion=complete-word
  '';
  zimInit = lib.mkOrder 550 ''
    ZIM_HOME="$HOME/.config/.zim"
    ZIM_CONFIG_FILE="$HOME/.config/.zimrc"
    # Install missing modules and update ''${ZIM_HOME}/init.zsh if missing or outdated.
    if [[ ! ''${ZIM_HOME}/init.zsh -nt ''${ZIM_CONFIG_FILE} ]]; then
      source ${pkgs.zimfw}/zimfw.zsh init
    fi
    # Initialize modules.
    source ''${ZIM_HOME}/init.zsh
    zimfw() {
      source ${pkgs.zimfw}/zimfw.zsh "$@"
    }
  '';
  customizations = lib.mkOrder 1500 ''
    # User toolchains (deduplicated by typeset -U path)
    # Optional: "$HOME/.bun/bin"
    path+=(
      "$HOME/.cargo/bin"
      "$HOME/.local/share/zvm/bin"
      "$HOME/Library/pnpm/bin"
      "$HOME/.local/bin"
      "$HOME/.orbstack/bin"
    )

    function setproxy() {
      export GIT_SSH_COMMAND='ssh -o ProxyCommand="nc -x 127.0.0.1:1080 -X 5 %h %p"'
      export all_proxy="socks5h://localhost:1080"
      export ALL_PROXY=$all_proxy
      export https_proxy="http://localhost:1080"
      export HTTPS_PROXY=$https_proxy
      export http_proxy=$https_proxy
      export HTTP_PROXY=$https_proxy
      export no_proxy="localhost,127.0.0.1,::1"
      export NO_PROXY=$no_proxy
    }

    function unsetproxy() {
      unset GIT_SSH_COMMAND
      unset all_proxy
      unset ALL_PROXY
      unset https_proxy
      unset HTTPS_PROXY
      unset http_proxy
      unset HTTP_PROXY
      unset no_proxy
      unset NO_PROXY
    }

    # Use proxy by default
    setproxy
  '';
  secrets = lib.mkOrder 1600 ''
    if [[ -r "$HOME/.dotfiles/nix-darwin/secrets.zsh" ]]; then
      source "$HOME/.dotfiles/nix-darwin/secrets.zsh"
    fi
  '';
in
lib.mkMerge [
  zshOpts
  zimInit
  customizations
  secrets
]
