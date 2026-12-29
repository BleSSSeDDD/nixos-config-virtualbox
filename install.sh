#!/usr/bin/env bash
set -e
if [ ! -f configuration.nix ]; then
    echo "Run this script from the repository root."
    exit 1
fi
mounts=$(lsblk -nr -o MOUNTPOINTS /dev/sda)
if [[ "$mounts" =~ [^[:space:]] ]] || mountpoint -q /mnt; then
    echo "Unmount /dev/sda partitions and /mnt before installing." >&2
    exit 1
fi
read -r -p "Erase /dev/sda? Type ERASE to continue: " confirm
[ "$confirm" = "ERASE" ] || exit 1
echo "Starting NixOS installation..."
sudo parted /dev/sda -- mklabel msdos || { echo "Partitioning failed"; exit 1; }
sudo parted /dev/sda -- mkpart primary 1MiB 100% || { echo "Partition creation failed"; exit 1; }
sudo udevadm settle
sudo mkfs.ext4 -L nixos /dev/sda1 || { echo "Filesystem creation failed"; exit 1; }
sudo mount /dev/sda1 /mnt || { echo "Mount failed"; exit 1; }
sudo nixos-generate-config --root /mnt || { echo "Config generation failed"; exit 1; }
sudo cp configuration.nix /mnt/etc/nixos/configuration.nix
sudo nixos-install || { echo "Installation failed"; exit 1; }
echo "Installation completed successfully!"
echo "Remove the live ISO from VirtualBox before rebooting."
