# Extra mounted storage.
{ ... }:

{
  fileSystems."/mnt/second" = {
    device = "/dev/disk/by-uuid/3c0f27ca-9407-4e06-bc35-5547da364149";
    fsType = "ext4"; # or "btrfs", "xfs", "ntfs-3g", "exfat"
    options = [ "nofail" "x-systemd.device-timeout=5s" ];
  };
}
