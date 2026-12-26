# modules/ssh.nix
{ pkgs, ... }:
{
  programs.ssh.startAgent = true;
  programs.ssh.extraConfig = ''
    Host github.com
      User git
      IdentityFile ~/.ssh/id_ed25519
      AddKeysToAgent yes
  '';
}
