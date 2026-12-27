{ ... }:
{
  imports = [
    ./boot.nix
    ./maintenance.nix
    ./networking.nix
    ./firewall.nix
    ./storage.nix
    ./desktop.nix
    ./gaming.nix
    ./dev.nix
    ./ssh.nix
  ];
}
