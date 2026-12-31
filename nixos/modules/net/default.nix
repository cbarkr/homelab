{ config, ... }:

{
  networking = {
    firewall = {
      enable = true;

      interfaces.enp3s0 = {
        allowedTCPPorts = [
          443 # Argo CD UI / API
          6443 # Kubernetes API
        ];
      };
    };

    networkmanager.enable = true;
  };

  services = {
    openssh = {
      enable = true;

      settings = {
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    tailscale.enable = true;

    avahi = {
      enable = true;

      settings.publish = {
        "disable-publishing" = false;
        "publish-addresses" = true;
      };
    };

    openiscsi = {
      enable = true;
      # Non-compliant IQN namespace, but who cares;
      # this is only internally-facing anyways
      name = "iqn.2000-10.internal.homelab:${config.networking.hostName}";
    };
  };

  boot.kernelModules = [ "iscsi_tcp" ];

  # Longhorn tries to execute `/usr/bin/nsenter`; but on NixOS,
  # this lives under `/run/current-system/sw/bin/`
  # NixOS doesn't use `/usr/local/bin`, so it should be safe to symlink
  # REF: https://github.com/longhorn/longhorn/issues/2166
  systemd.tmpfiles.rules = [
    "L+ /usr/local/bin - - - - /run/current-system/sw/bin/"
  ];
}
