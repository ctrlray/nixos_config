My personal NixOS config for two machines (desktop and laptop). Lots of it is AI generated.

## Layout

```
flake.nix                 nixosConfigurations.desktop / .laptop  (one line each, via mkHost)

SHARED (both machines)
hosts/common/             system side: packages.nix, hardware.nix, services.nix, aliases.nix, pyinit.nix,
                          time zone / locale / user / flakes, and the defaults my.wm + my.rice + my.cursor
home/                     Home Manager side
  rice/                   colour schemes: palettes + theme.nix, fastfetch.nix
  wm/                     one file per window manager: qtile, mango, sway, kitty, wallpaper
  bar/                    waybar (one bar for both machines)
  apps/                   user programs: cursor, fish, neovim, zathura, ...
modules/                  NixOS switches: window manager (wm/), VPN (ohm-vpn.nix)
dotfiles/                 plain config files (qtile, nvim, nvim themes)

PER MACHINE (only what the other machine must not have)
hosts/desktop/            boot/kernel, GPU, DDC monitor, desktop-only packages, ssh-agent
hosts/laptop/             boot, disko, eduroam, ssh, battery/backlight, laptop-only packages
  (same shape: default.nix, system-hardware/, system-software/, home/)
```

## License

Licensed under AGPL-3.0-or-later.

Palette 'rumda' is inspired from user hexonide (https://github.com/hexonide/rumda).
