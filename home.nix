# Home Manager entry point: imports feature modules.
{ ... }:

{
  imports = [
    ./modules/home/default.nix
  ];

  home.stateVersion = "26.11";
}
