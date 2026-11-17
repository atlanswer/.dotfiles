{ lib, pkgs, ... }: {
  home = {
    username = "agent";
    homeDirectory = lib.mkForce "/home/agent";

    stateVersion = "26.05";

    packages = with pkgs; [
      # Programming languages
      ## C/C++
      clang
      clang-tools
      libclang.lib
      cmake
      ninja
      ccache
      # JavaScript
      nodejs_latest
      # Cli
      scc
      dua
      dust
      xh
      curl
      wget
      file
      tree
    ];

    sessionVariables = {
      LIBCLANG_PATH = "${pkgs.libclang.lib}/lib";
    };
  };
  programs = {

    eza = {
      enable = true;
    };
    bat = {
      enable = true;
    };
    fzf = {
      enable = true;
      enableZshIntegration = false; # Managed by zim
      tmux = {
        enableShellIntegration = true;
      };
    };
    fd = {
      enable = true;
    };
    jq = {
      enable = true;
    };
    tealdeer = {
      enable = true;
      enableAutoUpdates = false;
      settings.updates = {
        auto_update = true;
        auto_update_interval_hours = 168;
      };
    };
    fastfetch = {
      enable = true;
    };
    difftastic = {
      enable = true;
      git.enable = true;
      jujutsu.enable = false;
    };
    neovim = {
      enable = true;
      defaultEditor = true;
      sideloadInitLua = true;
    };
    bun = {
      enable = true;
      package = null;
      enableGitIntegration = false;
      settings = {
        install = {
          linker = "isolated";
          globalStore = true;
          minimumReleaseAge = 259200;
        };
      };
    };
    tmux = {
      enable = true;
      clock24 = true;
      keyMode = "vi";
      mouse = true;
    };
    ripgrep = {
      enable = true;
    };
    starship = {
      enable = true;
      enableZshIntegration = true;
    };
    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
    yazi = {
      enable = true;
      enableZshIntegration = true;
      shellWrapperName = "y";
    };
    uv = {
      enable = true;
    };
    zsh = {
      enable = true;
      enableCompletion = false;
      enableVteIntegration = true;
      history = {
        append = true;
        expireDuplicatesFirst = true;
      };
      envExtra = "setopt no_global_rcs";
      initContent = import ./zshrc.nix { inherit lib pkgs; };
    };
    codex = {
      enable = false;
    };
    opencode = {
      enable = false;
      package = null;
    };
    home-manager = {
      enable = true;
    };
  };
}
