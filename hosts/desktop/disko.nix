# Disk layout of the desktop (UEFI, GPT), encrypted:
#
#   ESP (1G, unencrypted, /boot)
#   LUKS partition (rest of the disk)
#     └─ LVM volume group "pool"
#          ├─ swap (16G)
#          ├─ data (500G, ext4, /data)
#          └─ root (ext4, everything else)
#
# One LUKS container = one passphrase at boot for swap, root and data.
# disko generates fileSystems, swapDevices and boot.initrd.luks.devices, so
# hardware-configuration.nix must NOT contain any of those.
{
  disko.devices = {
    disk.main = {
      type = "disk";
      device = "/dev/nvme0n1";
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
          size = "16G";
          content = {
            type = "swap";
          };
        };
        data = {
          size = "500G";
          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/data";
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
