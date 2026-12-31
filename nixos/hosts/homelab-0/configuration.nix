{ ... }:

{
  fileSystems = {
    # Internal SATA SSD
    "/var/lib/longhorn" = {
      device = "/dev/disk/by-uuid/0136dd82-eda2-4584-a393-a545f34fefd6";
      fsType = "ext4";
      options = [
        "defaults"
        "nofail"
      ];
    };

    # External USB HDD
    "/mnt/backup" = {
      device = "/dev/disk/by-uuid/5c0c2534-d7c5-4f45-b464-2a10422fc1bf";
      fsType = "ext4";
      options = [
        "nofail"
        "noauto" # Do not mount automatically
        "x-systemd.automount" # Mount on-demand
      ];
    };
  };
}
