{ config, ... }:

{
  networking = {
    firewall = {
      enable = true;

      interfaces.enp3s0 = {
        allowedTCPPorts = [ 6443 ];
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
}
