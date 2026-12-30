{ ... }:

{
  fileSystems = {
    # Internal SATA SSD
    "/mnt/data" = {
      device = "/dev/disk/by-uuid/a445e547-44cb-4edb-b6ac-79f061fe1c7a";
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
