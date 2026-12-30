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
$ sudo mv /tmp/hardware/hardware-configuration.nix hosts/<hostname>
$ sudo chown -R nixos:users hosts/<hostname>
```

7. Commit and push the hardware configuration:

```shell
# Temporarily install the GitHub CLI in the current shell
$ nix --extra-experimental-features 'nix-command flakes' shell nixpkgs#gh

# Authenticate with GitHub
$ gh auth login

# Configure email/name (since `gh` doesn't seem to do so)
$ git config --global user.email "<user-email>"
$ git config --global user.name "<user-name>"

# Commit and push
$ git add hosts/<hostname>/hardware-configuration.nix
$ git commit -m 'add host <hostname> hardware configuration'
$ git push origin
```

8. Install the flake:

```shell
# Identify the target disk
$ lsblk -o NAME,SIZE,TYPE,MODEL

# Identify the device identifier (for `<disk-name>` in `lsblk` output)
$ ls -l /dev/disk/by-id/ | grep <disk-name>

# Install via `disko-install`
$ sudo nix --extra-experimental-features 'nix-command flakes' \
  run github:nix-community/disko/latest#disko-install -- \
  --write-efi-boot-entries \
  --flake .#<hostname> \
  --disk main /dev/disk/by-id/<disk-id>
```

> [!NOTE]
> `disko-install` may complain that `flake.nix` doesn't exist (even if it does!)
> If this happens, try prepending `path:` to the absolute path of the flake

## Post-installation ##

1. Reboot into the installed system:

```shell
$ sudo reboot
```

2. Clone the repo in the installed system:

```shell
$ git clone https://github.com/cbarkr/homelab ~/homelab
```

## Updates ##

```shell
$ sudo nixos-rebuild switch --flake ~/homelab/nixos
```
