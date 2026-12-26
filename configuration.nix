{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # boot.loader.systemd-boot.enable = true;
  boot.loader.limine.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine.secureBoot.enable = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
  boot.kernelParams = [ "zswap.enabled=1" "zswap.compressor=zstd" "zswap.max_pool_percent=20" ];
  hardware.enableRedistributableFirmware = true;

  # Cleanup
  boot.loader.limine.maxGenerations = 10;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  networking.hostName = "nixos-laptop"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  networking.nameservers = [
	  "1.1.1.1"
	  "1.0.0.1"
	  "2606:4700:4700::1111"
	  "2606:4700:4700::1001"
  ];
  networking.networkmanager.dns = "none";  # ignore the router's DNS

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  fileSystems."/mnt/second" = {
    device = "/dev/disk/by-uuid/3c0f27ca-9407-4e06-bc35-5547da364149";
    fsType = "ext4";   # or "btrfs", "xfs", "ntfs-3g", "exfat"
    options = [ "nofail" "x-systemd.device-timeout=5s" ];
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];  # needed on Wayland too

  hardware.nvidia = {
    open = true;                     # recommended for RTX 30 series
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = true;  # powers down the GPU when idle

    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;
      intelBusId = "PCI:0:2:0";      # use your values
      nvidiaBusId = "PCI:1:0:0";
    };
  };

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

  services.keyd = {
	enable = true;
  	keyboards.default = {
  		ids = [ "*" ];
  		settings.main.capslock = "esc";
      settings.main.esc = "`";
  	};
  };

  programs.umbriel.enable = true;
  programs.luciole.enable = true;
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "neru" ];
  };

  security.rtkit.enable = true;
  hardware.bluetooth.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  fonts.packages = with pkgs; [
   	noto-fonts
   	noto-fonts-color-emoji
   	nerd-fonts.geist-mono
  ];

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    neovim
    curl
    wget
    aria2
    qpwgraph
    pavucontrol
    sbctl
    git
  ];

  services.pipewire.extraConfig.pipewire."99-virtual-mic" = {
    "context.modules" = [
      {
        name = "libpipewire-module-loopback";
        args = {
          "node.description" = "Virtual Mic";
          "capture.props" = {
            "node.name" = "virtual_sink";
            "node.description" = "Virtual Mic Input";
            "media.class" = "Audio/Sink";
          };
          "playback.props" = {
            "node.name" = "virtual_mic";
            "node.description" = "Virtual Mic";
            "media.class" = "Audio/Source";
          };
        };
      }
    ];
  };

  programs.steam = {
    enable = true;                     # also sets up 32-bit graphics support
    remotePlay.openFirewall = true;    # optional
    extraPackages = with pkgs; [ mangohud ];
  };

  environment.sessionVariables = {
    # NVIDIA (value in bytes, about 12 GB)
    __GL_SHADER_DISK_CACHE_SIZE = "12000000000";
  };

  programs.gamemode.enable = true;     # optional performance boost

  programs.nix-ld.enable = true;

  nix.settings = {
	experimental-features = [ "nix-command" "flakes" ];
	extra-substituters = [ "https://cache.lantian.pub/lantian" "https://noctalia.cachix.org" ];
	extra-trusted-public-keys = [
		"lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
		"noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
	];
  };

  system.stateVersion = "26.11";
}
