{ ... }:
{
  imports = [
    ./apps.nix
    ./dev.nix
    ./shell.nix
    ./desktop.nix
    ./services.nix

    # Dotfiles
    ./dotfiles/browsers/browsers.nix
    ./dotfiles/noctalia.nix
    ./dotfiles/umbriel.nix
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
       "text/html" = "librewolf.desktop";
       "x-scheme-handler/http" = "librewolf.desktop";
       "x-scheme-handler/https" = "librewolf.desktop";
    };
  };
}
