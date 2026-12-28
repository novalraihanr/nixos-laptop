{ inputs, ... }:
{
  flake.modules.nixos.network = { pkgs, options, config, ... }: {
    imports = [ inputs.globalprotect-openconnect.nixosModules.default ];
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

    programs.globalprotect-openconnect = {
      enable = true;
      package = options.programs.globalprotect-openconnect.package.default.overrideAttrs
          (old: {
            buildInputs = old.buildInputs ++ [ pkgs.nettle_3 ];
          });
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
