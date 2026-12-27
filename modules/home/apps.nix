# User-facing desktop applications.
{ pkgs, inputs, ... }:

{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  home.packages = (with pkgs; [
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
  ]) ++ [
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  services.kdeconnect = {
    enable = true;
    indicator = true;
  };
}
