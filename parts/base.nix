{ ... }:
{
  flake.modules.nixos.base = { pkgs, ... }: {
    imports = [
      ../hardware-configuration.nix
    ];

    nix.settings = {
      experimental-features = [ "nix-command" "flakes" ];
      extra-substituters = [ "https://cache.lantian.pub/lantian" "https://noctalia.cachix.org" "https://freesmlauncher.cachix.org" ];
      extra-trusted-public-keys = [
        "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "freesmlauncher.cachix.org-1:Jcp5Q9wiLL+EDv8Mh7c6L9xGk+lXr7/otpKxMOuBuDs="
      ];
    };

    system.stateVersion = "26.11";

    # Bootloader, kernel, and boot-time hardware support.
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

    networking.hostName = "nixos-laptop";

    # Set your time zone.
    time.timeZone = "Asia/Jakarta";

    # Select internationalisation properties.
    i18n.defaultLocale = "en_US.UTF-8";

    users.users.neru = {
      isNormalUser = true;
      extraGroups = [ "wheel" "networkmanager" "gamemode" ]; # Enable ‘sudo’ for the user.
      packages = with pkgs; [
        tree
      ];
    };

    # Extra mounted storage.
    fileSystems."/mnt/second" = {
      device = "/dev/disk/by-uuid/3c0f27ca-9407-4e06-bc35-5547da364149";
      fsType = "ext4"; # or "btrfs", "xfs", "ntfs-3g", "exfat"
      options = [ "nofail" "x-systemd.device-timeout=5s" ];
    };

    # Cleanup.
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    nix.optimise.automatic = true;
  };

  flake.modules.homeManager.base = { ... }: {
    home.stateVersion = "26.11";
  };
}
