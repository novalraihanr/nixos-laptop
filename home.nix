# Home Manager entry point: imports feature modules.
{ ... }:

{
  imports = [
    ./modules/home/apps.nix
    ./modules/home/dev.nix
    ./modules/home/shell.nix
    ./modules/home/desktop.nix
    ./modules/home/services.nix
  ];

  home.stateVersion = "26.11";
}
