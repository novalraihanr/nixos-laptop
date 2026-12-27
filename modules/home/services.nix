# User services.
{ pkgs, ... }:

{
  systemd.user.services.aria2 = {
    Unit.Description = "aria2 RPC server";
    Service = {
      ExecStart = "${pkgs.aria2}/bin/aria2c --enable-rpc --rpc-listen-port=6800 --dir=%h/Downloads --continue=true --no-conf";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
