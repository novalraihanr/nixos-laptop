{ config, ... }:
{
  xdg.configFile."umbriel".source =
    config.lib.file.mkOutOfStoreSymlink "/etc/nixos/modules/home/dotfiles/umbriel";
}
