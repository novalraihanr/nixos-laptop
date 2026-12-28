{ ... }:
{
  flake.modules.nixos.gaming = { pkgs, ... }: {
    # Gaming and performance tooling.
    programs.steam = {
      enable = true; # also sets up 32-bit graphics support
      remotePlay.openFirewall = true; # optional
      extraPackages = with pkgs; [ mangohud ];
    };

    programs.gamemode = {
      enable = true;
      settings.custom = {
        start = "${pkgs.power-profiles-daemon}/bin/powerprofilesctl set performance";
        end = "${pkgs.power-profiles-daemon}/bin/powerprofilesctl set balanced";
      };
    };
  };
}
