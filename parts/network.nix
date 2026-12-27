{ ... }:
{
  flake.modules.nixos.network = { ... }: {
    # NetworkManager and DNS configuration.
    networking.networkmanager.enable = true;

    networking.nameservers = [
      "1.1.1.1"
      "1.0.0.1"
      "2606:4700:4700::1111"
      "2606:4700:4700::1001"
    ];
    networking.networkmanager.dns = "none"; # ignore the router's DNS

    networking.firewall = {
      allowedTCPPorts = [ 54345 ];
      allowedUDPPorts = [ 54345 ];
    };

    # SSH.
    programs.ssh.startAgent = true;
    programs.ssh.extraConfig = ''
      Host github.com
        User git
        IdentityFile ~/.ssh/id_ed25519
        AddKeysToAgent yes
    '';
  };
}
