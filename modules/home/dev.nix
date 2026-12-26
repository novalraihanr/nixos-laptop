# User development tools and Git configuration.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nodejs
    opencode
    tldr

    # Nix for Zed
    nil
    nixd
  ];

  programs.git = {
    enable = true;
    settings.user = {
      name = "novalraihanr";
      email = "sleepyneko23@gmail.com";
    };
  };

  programs.zed-editor = {
    enable = true;
  };

  programs.direnv = {
    enable = true; # auto-load project dev shells
    nix-direnv.enable = true;
  };
}
