{ ... }:

{
  networking = {
    firewall.enable = true;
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
  };
}
