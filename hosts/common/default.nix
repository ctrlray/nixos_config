# Everything the two machines SHARE on the system side. Both hosts import only this folder
# (plus their own files), so a change here lands on desktop AND laptop.
#
# Where things go (the same rule for packages, services and Home Manager programs):
#
#   shared          hosts/common/   (system)   and   home/   (Home Manager)      <- most things
#   desktop only    hosts/desktop/
#   laptop only     hosts/laptop/
#
# Rule of thumb: put it in the shared pool first; move it to a host folder only when the
# other machine really must not have it.
{ lib, ... }:

{
  imports = [
    ../../modules # wm switch (my.wm), rice switch (my.rice), VPN
    ./packages.nix
    ./hardware.nix
    ./services.nix
    ./aliases.nix
    ./pyinit.nix
    ./pwdcp.nix
  ];

  # Look and window manager: ONE switch for both machines.
  # A host can still override it with a plain `my.wm = "..."` / `my.rice = "..."` / `my.cursor = "..."` in its
  # default.nix (that wins over these mkDefault values).
  my.wm = lib.mkDefault "mango"; # "mango", "sway" or "qtile" (see modules/wm/default.nix)
  my.rice = lib.mkDefault "moss"; # any file in home/rice/palettes/, null = the WM's default
  my.cursor = lib.mkDefault "pixel"; # "pixel" (own, follows the rice), "posy", "catppuccin-mocha", ... see home/apps/cursor.nix

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  # Extra groups are added by each host (lists from several files are merged).
  users.users."eray" = {
    isNormalUser = true;
    description = "eray";
    extraGroups = [
      "wheel"
      "networkmanager"
      "libvirtd"
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Garbage collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };
}
