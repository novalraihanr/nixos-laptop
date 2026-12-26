# Gaming and performance tooling.
{ pkgs, ... }:

{
  programs.steam = {
    enable = true; # also sets up 32-bit graphics support
    remotePlay.openFirewall = true; # optional
    extraPackages = with pkgs; [ mangohud ];
  };

  programs.gamemode.enable = true; # optional performance boost
}
