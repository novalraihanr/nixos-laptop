{ ... }:
{
  flake.modules.nixos.dev = { pkgs, ... }: {
    # Nix daemon, development tools, and base CLI utilities.
    nixpkgs.config.allowUnfree = true;

    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        # X11 related (the ones you're currently missing and may continue to miss)
        libX11
        libXcursor
        libXext
        libXfixes
        libXi
        libXinerama
        libXrandr
        libXrender

        # OpenGL / graphics
        libGLU
        libglvnd

        # Audio
        alsa-lib
        libpulseaudio

        # Others
        git
        zlib
        udev
        gcc-unwrapped.lib
      ];
    };
    programs.zsh.enable = true;
    users.users.neru.shell = pkgs.zsh;

    environment.systemPackages = with pkgs; [
      vim
      curl
      wget
      aria2
      git

      podman-compose
    ];

    virtualisation.podman = {
      enable = true;
      dockerCompat = true; # lets you type `docker`
      defaultNetwork.settings.dns_enabled = true;
    };

    virtualisation.containers.registries.settings = {
      unqualified-search-registries = [ "docker.io" ];
    };
  };

  flake.modules.homeManager.dev = { pkgs, ... }: {
    # User development tools and Git configuration.
    home.packages = with pkgs; [
      nodejs
      opencode
      antigravity-cli
      tldr
      lazygit

      _9router
    ];

    programs.antigravity-cli = {
      enable = true;
    };

    programs.neovim = {
      enable = true;
      defaultEditor = true;

      initLua = ''
        vim.g.mapleader = " "
        vim.g.maplocalleader = " "

        require("options")
        require("keymaps")
        require("autocmds")
        require("plugins")
      '';

      # Added to Neovim's PATH only, not to your profile
      extraPackages = with pkgs; [
        # LSP
        lua-language-server
        stylua
        nil
        nixfmt
        typescript-language-server
        pyright
        vscode-langservers-extracted # HTML, CSS, JSON, ESLint
        tailwindcss-language-server
        bash-language-server
        yaml-language-server
        clang-tools # C, C++
        gopls # Go
        rust-analyzer # Rust
        marksman # Markdown
        taplo # TOML
        ruff

        lua5_1
        tree-sitter
        ripgrep
        gcc
        fzf
        fd
        wl-clipboard
        luarocks
        go
        cargo
        rustc
      ];
    };

    programs.git = {
      enable = true;
      settings.user = {
        name = "novalraihanr";
        email = "sleepyneko23@gmail.com";
      };
    };

    programs.zed-editor = {
      enable = true;
      extraPackages = with pkgs; [
        nil
        nixd
        nixfmt
      ];
    };

    programs.direnv = {
      enable = true; # auto-load project dev shells
      nix-direnv.enable = true;
    };

    # Shell, prompt, and terminal quality-of-life tools.
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true; # grey suggestions from history
      syntaxHighlighting.enable = true; # colors commands as you type
      historySubstringSearch.enable = true; # type part of a command, press Up

      history = {
        size = 50000;
        save = 50000;
        ignoreAllDups = true;
      };

      plugins = [
        {
          name = "fzf-tab"; # fuzzy Tab completion menu
          src = pkgs.zsh-fzf-tab;
          file = "share/fzf-tab/fzf-tab.plugin.zsh";
        }
      ];

      shellAliases = {
        ".." = "cd ..";
        up = "sudo nixos-rebuild switch --flake /etc/nixos#nixos-laptop";
        upgrade = "nix flake update && sudo nixos-rebuild switch --flake /etc/nixos#nixos-laptop";
        cd = "z";
        cat = "bat";
        ls = "eza";

        vpnbps = "gpclient connect --hip --browser librewolf vpn.bps.go.id";
        setvpnbps = "sudo ip link set dev tun0 mtu 1400";

      };
    };

    programs.fzf.enable = true; # Ctrl+R history, Ctrl+T files
    programs.zoxide.enable = true; # `z proj` jumps to frequent folders
    programs.eza.enable = true; # better ls, with ls/ll aliases
    programs.bat.enable = true;

    programs.tmux = {
      enable = true;
      extraConfig = ''
                                                    # Prefix: Ctrl-a instead of Ctrl-b
                                                      unbind C-b
                                                      set -g prefix C-s
                                                      bind C-s send-prefix

                                                      # General
                                                      set -g mouse on
                                                      set -g history-limit 50000
                                                      set -sg escape-time 10
                                                      set -g focus-events on
                                                      set -g set-clipboard on
                    																	
        																							# Status bar: monochrome, transparent
        																							set -g status-position top
        																							set -g status-interval 5
        																							set -g status-style "bg=default,fg=colour250"

        																							# Left: session name
        																							set -g status-left-length 30
        																							set -g status-left "#[fg=colour255,bold]#S #[fg=colour240,nobold]| "

        																							# Windows
        																							setw -g window-status-style "bg=default,fg=colour244"
        																							setw -g window-status-current-style "bg=default,fg=colour255,bold"
        																							setw -g window-status-format " #I:#W "
        																							setw -g window-status-current-format " #I:#W#{?window_zoomed_flag, [Z],} "
        																							setw -g window-status-activity-style "bg=default,fg=colour250,underscore"
        																							setw -g window-status-bell-style "bg=default,fg=colour255,reverse"

        																							# Right: prefix indicator, host, date and time
        																							set -g status-right-length 80
        																							set -g status-right "#(${pkgs.tmuxPlugins.continuum}/share/tmux-plugins/continuum/scripts/continuum_save.sh)#{?client_prefix,#[reverse] PREFIX #[noreverse] ,}#[fg=colour244]#h | %a %d %b %H:%M "

                                                      # Colors
                                                      set -g default-terminal "tmux-256color"
                                                      set -ag terminal-overrides ",xterm-256color:RGB"

                                                      # Number windows and panes from 1
                                                      set -g base-index 1
                                                      setw -g pane-base-index 1
                                                      set -g renumber-windows on

                                                      # Split with | and -, keeping the current directory
                                                      bind | split-window -h -c "#{pane_current_path}"
                                                      bind - split-window -v -c "#{pane_current_path}"
                                                      bind c new-window -c "#{pane_current_path}"

                                                      # Vim-style pane movement and resizing
                                                      bind h select-pane -L
                                                      bind j select-pane -D
                                                      bind k select-pane -U
                                                      bind l select-pane -R
                                                      bind -r H resize-pane -L 5
                                                      bind -r J resize-pane -D 5
                                                      bind -r K resize-pane -U 5
                                                      bind -r L resize-pane -R 5

                                                      # Vi keys in copy mode
                                                      setw -g mode-keys vi
                                                      bind -T copy-mode-vi v send -X begin-selection
                                                      bind -T copy-mode-vi y send -X copy-selection-and-cancel

                            													bind / display-popup -E -w 80% -h 80% "tmux list-keys | less"

                                                      # Reload config with prefix + r
                                                      bind r source-file /etc/tmux.conf \; display "Config reloaded"

                                    									set -g @resurrect-capture-pane-contents 'on'
                                    									set -g @continuum-restore 'on'
                                            				'';
      plugins = with pkgs.tmuxPlugins; [
        sensible
        yank
        vim-tmux-navigator
        resurrect
        continuum
      ];
    };

    programs.starship = {
      enable = true;
      settings = {
        palette = "grey";
        format = "$username$hostname$directory$fill[$all](grey)$time$line_break$character";

        # ── Shell interaction ──────────────────────────────────────────
        character = {
          success_symbol = "[@](bold green)";
          error_symbol = "[@](bold red)";
        };

        fill = {
          symbol = "─";
          style = "#222222";
        };

        # ── Context modules ────────────────────────────────────────────
        username = {
          style_user = "#777777";
          style_root = "bold #777777";
          format = "[$user]($style)";
          show_always = false;
        };

        hostname = {
          ssh_only = true;
          style = "#777777";
          format = "[$hostname]($style)";
          disabled = false;
        };

        directory = {
          truncation_length = 4;
          truncate_to_repo = true;
          style = "#777777";
          format = "[$path]($style)";
        };

        shell.disabled = true;

        # ── Time ────────────────────────────────────────────────────────
        time = {
          disabled = false;
          time_format = "%F %T";
          style = "#444444";
          format = "[$time]($style)";
        };

        # ── Command duration ──────────────────────────────────────────
        cmd_duration = {
          min_time = 10000;
          style = "#777777";
          format = "[⏱ $duration]($style)";
        };

        # ── Git modules ────────────────────────────────────────────────
        git_branch = {
          symbol = "git ";
        };

        # ── Language runtimes ──────────────────────────────────────────
        nodejs = {
          symbol = "node ";
          style = "#777777";
          format = "[$symbol($version )]($style)";
        };

        rust = {
          symbol = "rs ";
          style = "#777777";
          format = "[$symbol($version )]($style)";
        };

        golang = {
          symbol = "go ";
          style = "#777777";
          format = "[$symbol($version )]($style)";
        };

        python = {
          symbol = "py ";
          style = "#777777";
          format = "[$symbol($version )]($style)";
        };

        # ── Cloud / DevOps ──────────────────────────────────────────────
        aws = {
          symbol = "aws ";
          style = "#777777";
          format = "[$symbol($profile )]($style)";
        };

        gcloud = {
          symbol = "gcp ";
          style = "#777777";
          format = "[$symbol($active )]($style)";
        };

        kubernetes = {
          symbol = "k8s ";
          style = "#777777";
          format = "[$symbol\\($context\\)]($style)";
        };

        terraform = {
          symbol = "tf ";
          style = "#777777";
          format = "[$symbol($workspace)]($style)";
        };

        # ── Package management ──────────────────────────────────────────
        package = {
          symbol = "package ";
          style = "#777777";
          format = "[$symbol$version]($style)";
        };

        # ── System modules ──────────────────────────────────────────────
        jobs = {
          symbol = "⚙ ";
          style = "#777777";
          format = "[$symbol$number]($style)";
          threshold = 1;
        };

        memory_usage.disabled = true;
        battery.disabled = true;

        shlvl = {
          style = "#777777";
          format = "[$shlvl]($style)";
          threshold = 2;
        };

        # ── Palette (all colours mapped to a single grey) ───────────────
        palettes.grey = {
          grey = "#777777";
          none = "#777777";
          white = "#777777";
          rosewater = "#777777";
          flamingo = "#777777";
          pink = "#777777";
          mauve = "#777777";
          maroon = "#777777";
          peach = "#777777";
          sky = "#777777";
          sapphire = "#777777";
          blue = "#777777";
          lavender = "#777777";
          text = "#777777";
          subtext1 = "#777777";
          subtext0 = "#777777";
          overlay2 = "#777777";
          overlay1 = "#777777";
          overlay0 = "#777777";
          surface2 = "#777777";
          surface1 = "#777777";
          surface0 = "#777777";
          base = "#777777";
          mantle = "#777777";
          crust = "#777777";
          background = "#777777";
          current_line = "#777777";
          foreground = "#777777";
          comment = "#777777";
          cyan = "#777777";
          green = "#777777";
          orange = "#777777";
          purple = "#777777";
          red = "#777777";
          yellow = "#777777";
        };
      };
    };
  };
}
