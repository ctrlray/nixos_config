{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      ./modules
    ];

  # Bootloader. 
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; 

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

# Configure keymap in X11
services.xserver.xkb = {
	layout = "de";
	variant = "";
	};

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."eray" = {
    isNormalUser = true;
    description = "eray";
    extraGroups = [ "networkmanager" "wheel" "i2c" ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

system.stateVersion = "26.05"; 

# Flakes
nix.settings.experimental-features = [ "nix-command" "flakes" ];

# Aliases
environment.shellAliases = { 
	rebuild = "git -C /etc/nixos add -A && sudo nixos-rebuild switch --flake /etc/nixos#nixos";
	vim = "nvim";
};

# i2c for ddcutil/change monitor brightness
hardware.i2c.enable = true;

# Authentication keyring
services.gnome.gnome-keyring.enable = true;
security.pam.services.ly.enableGnomeKeyring = true;

# Localsend
programs.localsend.enable = true;
}
