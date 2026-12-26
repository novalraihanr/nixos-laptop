# User-facing desktop applications.
{ pkgs, inputs, ... }:

{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  programs.zen-browser.enable = true;

  home.packages = (with pkgs; [
    kitty
    fastfetch
    btop
    librewolf
    discord
    vesktop
    faugus-launcher

    protonplus
    goverlay
    mangohud

    android-mic
  ]) ++ [
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
