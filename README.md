My personal NixOS config for two machines (desktop and laptop). Lots of it is AI generated.

Licensed under AGPL-3.0-or-later.

## Layout

```
flake.nix                 nixosConfigurations.desktop / .laptop  (one line each, via mkHost)
hosts/
  common.nix              identical on both: time zone, locale, user, flakes. NO packages.
  desktop/                everything of the desktop (mango, NVIDIA, ...)
    default.nix           system entry: boot, my.wm, my.rice, aliases
    hardware-configuration.nix
    system-hardware/      gpu, sound, printer, bluetooth
    system-software/      system packages and services
    home/                 Home Manager: user programs, bar, cursor
  laptop/                 everything of the laptop (sway, NetworkManager, eduroam, ...)
    (same shape)
modules/                  shared NixOS modules: window-manager switch (wm/), VPN (ohm-vpn.nix)
home/                     shared Home Manager modules
  wm/                     one file per window manager: qtile, mango, sway, wallpaper
  rice/                   colour schemes: palettes/{nordic,ultraviolet,gold,moss,rose}.nix + theme.nix, fastfetch.nix
dotfiles/                 plain config files (qtile, nvim, nvim themes, wallpapers)
```

Rule: packages are never shared. Each machine lists its own in `hosts/<host>/`. What is shared
are *mechanisms* (the WM switch, the rice engine) that only install something when a machine
selects it.

## Rebuild

```
rebuild                                                   # alias, does the git add for you
sudo nixos-rebuild switch --flake /etc/nixos#desktop      # or #laptop
```

New files must be `git add`ed first (flakes only see tracked files); the alias does that.

## Window managers and rices

- `my.wm` (qtile / mango / sway) and `my.rice` are set per machine in `hosts/<host>/default.nix`.
- Each WM has a default rice: mango = nordic, qtile = ultraviolet, sway = gold. moss and rose are extra rices: set `my.rice = "moss";` (or `"rose"`) to use them with any WM.
- Text sizes are per machine: `my.ui.fontSize.{terminal,launcher,bar}` in `hosts/<host>/default.nix`
  (kitty pt, fuzzel/rofi/tofi pt, waybar px).   Programs that only one machine has (zathura, keepassxc on the desktop) are sized in `hosts/<host>/home/`.
- Add a rice: copy a file in `home/rice/palettes/`, recolour it, copy `dotfiles/nvim-themes/nordic`
  to `dotfiles/nvim-themes/<name>`. Optional wallpaper: `dotfiles/wallpapers/<name>.jpg`.
- Add a machine: copy `hosts/laptop`, new `hardware-configuration.nix` (`nixos-generate-config`),
  add one line to `flake.nix`.

## License

Licensed under AGPL-3.0-or-later.

Palette 'rumda' is inspired from user hexonide (https://github.com/hexonide/rumda).
