# System entry point: imports, hostname, basics, and state version.
{ config, lib, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ./modules/boot.nix
    ./modules/networking.nix
    ./modules/storage.nix
    ./modules/desktop.nix
    ./modules/gaming.nix
    ./modules/dev.nix
    ./modules/ssh.nix
  ];

  networking.hostName = "nixos-laptop";

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.neru = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "gamemode" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  programs.zsh.enable = true;
  users.users.neru.shell = pkgs.zsh;

  system.stateVersion = "26.11";
}
