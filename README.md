# NixOS on VirtualBox

BIOS VM with GRUB, KDE Plasma 5 and VirtualBox guest integration.
The configuration enables automatic login for the local `nixos` user.

**`install.sh` repartitions and formats `/dev/sda`.** Use it only in a fresh VM with an empty disk.
Review [configuration.nix](configuration.nix) and change the initial password before installation.

From the NixOS live environment, run `bash install.sh` from this checkout.
