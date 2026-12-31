# Hedgehog CanvOS

Current provider: `ghcr.io/spectrocloud-labs/hedgehog-canvos:kubeadm-1.35.3-v4.10.22-hedgehog2`.

Ubuntu 24.04 amd64, CanvOS v4.10.22 and PXK-E 1.35.3. The Wi-Fi build extends the pinned hedgehog1 image with wpasupplicant, libpcsclite1, iw and rfkill. Both images include ethtool. Use the manual Wi-Fi workflow on main. The original publish workflow is for hedgehog1 only.

For a matching installer, apply wifi-install.sh to the unpacked hedgehog1 installer root with the packages from wifi.lock under /tmp/hedgehog-wifi, then repack the root and replay the original UEFI and BIOS boot catalog. Keep all site settings, wireless credentials, SSH access and Palette registration data on private media. Do not upload site media to this repository.
