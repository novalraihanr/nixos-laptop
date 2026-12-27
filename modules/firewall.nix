{ ... }:
{
  networking.firewall = {
    allowedTCPPorts = [ 54345 ];
    allowedUDPPorts = [ 54345 ];
  };
}
