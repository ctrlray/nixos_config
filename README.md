My personal NixOS config for two machines (desktop and laptop). Lots of it is AI generated.

## Layout

```
flake.nix                 nixosConfigurations.desktop / .laptop  (one line each, via mkHost)
hosts/
  common.nix              identical on both: time zone, locale, user, flakes. NO packages.
  desktop/                everything of the desktop 
    default.nix           system entry: boot, my.wm, my.rice, aliases
    hardware-configuration.nix
    system-hardware/      gpu, sound, printer, bluetooth
    system-software/      system packages and services
    home/                 Home Manager: user programs, bar, cursor
  laptop/                 everything of the laptop 
    (same shape as desktop)
modules/                  shared NixOS modules: window-manager switch (wm/), VPN (ohm-vpn.nix)
home/                     shared Home Manager modules
  wm/                     one file per window manager: qtile, mango, sway, wallpaper
  rice/                   colour schemes: palettes + theme.nix, fastfetch.nix
dotfiles/                 plain config files (qtile, nvim, nvim themes)
```

Packages are not shared between machines. Each machine lists its own in `hosts/<host>/`. What is shared
are mechanisms (wm switch, rice switch) that only install something when a machine selects it.

## License

Licensed under AGPL-3.0-or-later.

Palette 'rumda' is inspired from user hexonide (https://github.com/hexonide/rumda).
