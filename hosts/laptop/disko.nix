# Disk layout of the laptop (UEFI, GPT), encrypted:
#
#   ESP (512M, unencrypted, /boot)
#   LUKS partition (rest of the disk)
#     └─ LVM volume group "pool"
#          ├─ swap (8G)
#          └─ root (ext4, everything else)
#
# One LUKS partition = one passphrase at boot, covering swap too (so nothing
# sensitive leaks into unencrypted swap). LVM is only used to split that one
# encrypted container into swap + root.
# disko generates fileSystems/swapDevices AND boot.initrd.luks.devices, so
# hardware-configuration.nix must NOT contain any of those.
{
  disko.devices = {
    disk.main = {
      type = "disk";
      device = "/dev/sda";
      content = {
        type = "gpt";
        partitions = {
          ESP = {
            size = "1G";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [ "umask=0077" ];
            };
          };
          luks = {
            size = "100%";
            content = {
              type = "luks";
              name = "cryptroot"; # shows up as /dev/mapper/cryptroot
              # No passwordFile: disko asks for the passphrase when it formats.
              # settings.allowDiscards = true; # SSD only: enables TRIM (small privacy trade-off)
              content = {
                type = "lvm_pv";
                vg = "pool";
              };
            };
          };
        };
      };
    };

    lvm_vg.pool = {
      type = "lvm_vg";
      lvs = {
        swap = {
          size = "8G"; # adjust to taste
          content = {
            type = "swap";
          };
        };
        root = {
          size = "100%FREE";
          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        };
      };
    };
  };
}
