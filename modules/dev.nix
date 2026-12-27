# Nix daemon, development tools, and base CLI utilities.
{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    neovim
    curl
    wget
    aria2
    git

    podman-compose
  ];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # lets you type `docker`
    defaultNetwork.settings.dns_enabled = true;
  };

  virtualisation.containers.registries.settings = {
    unqualified-search-registries = [ "docker.io" ];
  };

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    extra-substituters = [ "https://cache.lantian.pub/lantian" "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };


}
