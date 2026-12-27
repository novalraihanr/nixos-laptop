{ config, lib, ... }:
let
  dotfiles = "/etc/nixos/modules/home/dotfiles";
  link = config.lib.file.mkOutOfStoreSymlink;
  state = "${config.xdg.stateHome}/noctalia";
in
{
  xdg.configFile."noctalia".source = link "${dotfiles}/noctalia";
  home.activation.linkNoctaliaSettings =
     lib.hm.dag.entryAfter [ "linkGeneration" ] ''
       run mkdir -p ${state}
       run ln -sfn ${dotfiles}/noctalia-settings/noctalia-settings.toml ${state}/settings.toml
     '';
}
