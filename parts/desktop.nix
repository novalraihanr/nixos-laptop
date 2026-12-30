{ ... }:
{
  flake.modules.nixos.desktop = { pkgs, config, ... }: {
    # Desktop, display, audio, and hardware integration.

    # Printing.
    services.printing.enable = true;

    # Sound.
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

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

    # Touchpad support (enabled by default in most desktop managers).
    services.libinput.enable = true;

    # Graphics and NVIDIA Optimus.
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    services.xserver.videoDrivers = [ "nvidia" ]; # needed on Wayland too

    hardware.nvidia = {
      open = true; # recommended for RTX 30 series
      modesetting.enable = true;
      nvidiaSettings = true;
      videoAcceleration = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      powerManagement.enable = true;
      powerManagement.finegrained = true; # powers down the GPU when idle

      prime = {
        offload.enable = true;
        offload.enableOffloadCmd = true;
        intelBusId = "PCI:0:2:0"; # use your values
        nvidiaBusId = "PCI:1:0:0";
      };
    };

    environment.sessionVariables = {
      # NVIDIA (value in bytes, about 12 GB)
      __GL_SHADER_DISK_CACHE_SIZE = "12000000000";
    };

    # Keyboard remapping.
    services.keyd = {
      enable = true;
      keyboards.default = {
        ids = [ "*" ];
        settings.main.capslock = "esc";
        settings.main.esc = "`";
      };
    };

    # Desktop shell, greeting, and system integration.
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

    programs.kdeconnect.enable = true;

    fonts.packages = with pkgs; [
      noto-fonts
      noto-fonts-color-emoji
      nerd-fonts.geist-mono
    ];

    environment.systemPackages = with pkgs; [
      qpwgraph
      pavucontrol
      btop-cuda
    ];
  };

  flake.modules.homeManager.desktop = { pkgs, ... }: {
    # User-level desktop appearance.
    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
      gtk.enable = true;
      x11.enable = true;
    };

    xdg.systemDirs.data = [
      "/home/neru/.local/share/flatpak/exports/share"
    ];
  };
}
