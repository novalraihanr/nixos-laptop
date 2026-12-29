{ ... }:
{
  flake.modules.nixos.apps = { pkgs, inputs, ... }: {
    services.flatpak.enable = true;
  };
  flake.modules.homeManager.apps = { pkgs, inputs, ... }: {
    imports = [
      # Dotfiles
      ../modules/home/dotfiles/browsers/browsers.nix
      ../modules/home/dotfiles/noctalia.nix
      ../modules/home/dotfiles/umbriel.nix
    ];

    # User-facing desktop applications.
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };

    home.packages =
      (with pkgs; [
        kitty
        fastfetch

        discord
        vesktop
        faugus-launcher
        protonplus
        goverlay
        mangohud

        android-tools
        android-mic
      ])
      ++ [
        inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

    services.kdeconnect = {
      enable = true;
      indicator = true;
    };

    # User services.
    systemd.user.services.aria2 = {
      Unit.Description = "aria2 RPC server";
      Service = {
        ExecStart = "${pkgs.aria2}/bin/aria2c --enable-rpc --rpc-listen-port=6800 --dir=%h/Downloads --continue=true --no-conf";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "default.target" ];
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = "librewolf.desktop";
        "x-scheme-handler/http" = "librewolf.desktop";
        "x-scheme-handler/https" = "librewolf.desktop";
      };
    };
  };
}
