# NixOS #

## Pre-installation ##

1. Scaffold the host configuration:

> [!NOTE]
> Assuming `<hostname>` is the name of the *new* [host](./hosts/)

```shell
# Clone repo (if necessary)
$ git clone https://github.com/cbarkr/homelab.git
$ cd homelab/nixos

# Scaffold placeholder hardware configuration
$ mkdir -p hosts/<hostname>
$ touch hosts/<hostname>/hardware-configuration.nix
```

2. Add `<hostname>` to the `hosts` array in [`flake.nix`](./flake.nix):

```diff
       hosts = [
        # ...
+        "<hostname>"
       ];
```

3. Commit and push the host configuration:

```shell
$ git add flake.nix hosts/<hostname>
$ git commit -m 'add host <hostname>'
$ git push origin
```

## Installation ##

1. Create a live USB from a [NixOS installer ISO](https://nixos.org/download/#nixos)
2. Boot into the live USB from the target host
3. Connect to the internet
4. Generate the NixOS hardware configuration:

```shell
$ sudo nixos-generate-config --no-filesystems --dir /tmp/hardware
```

5. Clone the repo to `/tmp`:

```shell
$ git clone https://github.com/cbarkr/homelab.git /tmp/homelab
$ cd /tmp/homelab/nixos
```

6. Move the hardware configuration to the host configuration:

```shell
$ mv /tmp/hardware/hardware-configuration.nix hosts/<hostname>
```

7. Commit and push the hardware configuration:

```shell
# Temporarily install the GitHub CLI in the current shell
$ nix shell nixpkgs#gh

# Authenticate with GitHub
$ gh auth login

# Commit and push
$ git add hosts/<hostname>/hardware-configuration.nix
$ git commit -m 'add host <hostname> hardware configuration'
$ git push origin
```

8. Install the flake:

```shell
# Identify the target disk
$ lsblk -o NAME,SIZE,TYPE,MODEL

# Identify the device identifier
$ ls -l /dev/disk/by-id/

# Install via `disko-install`
$ sudo nix run github:nix-community/disko/latest#disko-install -- \
  --write-efi-boot-entries \
  --flake .#<hostname> \
  --disk main /dev/disk/by-id/<disk-id>
```

## Post-installation ##

1. Reboot into the installed system:

```shell
$ sudo reboot
```
