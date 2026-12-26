# User services.
{ pkgs, ... }:

{
  systemd.user.services.aria2 = {
    Unit.Description = "aria2 RPC daemon";
    Service = {
      ExecStart = "${pkgs.aria2}/bin/aria2c --enable-rpc";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
