# Bootloader, kernel, and boot-time hardware support.
{ pkgs, ... }:

{
  boot.loader.limine.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine.secureBoot.enable = true;
  boot.loader.limine.maxGenerations = 10;

  # Use latest kernel.
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
  boot.kernelParams = [ "zswap.enabled=1" "zswap.compressor=zstd" "zswap.max_pool_percent=20" ];
  hardware.enableRedistributableFirmware = true;

  environment.systemPackages = with pkgs; [
    sbctl
  ];
}
