{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Kernel
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelPackages =
    (import inputs.nixpkgs-kernel {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    }).linuxKernel.packages.linux_7_3;

  networking.hostName = "nixos";

  # Window manager: "qtile" or "mango" (see modules/wm/default.nix)
  my.wm = "mango";

  # Look (see home/rice/): leave commented = the WM's default (mango: nordic, qtile: ultraviolet).
  # my.rice = "ultraviolet";

  # Enable networking
  networking.networkmanager.enable = true;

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
  users.users."eray" = {
    isNormalUser = true;
    description = "eray";
    extraGroups = [
      "networkmanager"
      "wheel"
      "i2c"
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";

  # Flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Aliases
  environment.shellAliases = {
    rebuild = "git -C /etc/nixos add -A && sudo nixos-rebuild switch --flake /etc/nixos#nixos";
    share-on = "systemctl --user start sunshine";
    share-off = "systemctl --user stop sunshine";
  };

  # Authentication keyring
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;
}
