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

# Enable Qtile
services.xserver = {
	enable = true;
	windowManager.qtile.enable = true;
};

# Ly
services.displayManager.ly.enable = true;

# Configure keymap in X11
services.xserver.xkb = {
	layout = "de";
	variant = "";
	};

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."eray" = {
    isNormalUser = true;
    description = "eray";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

system.stateVersion = "26.05"; 

# Picom
services.picom = {
    enable = true;
    backend = "glx";
    vSync = true;
    shadow = true;
    shadowOpacity = 0.5;
    settings = {
      corner-radius = 0;
      shadow-radius = 14;
      shadow-color = "#8b5cf6";
    };
  };

# Font
fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

# Flakes
nix.settings.experimental-features = [ "nix-command" "flakes" ];

# Aliases
environment.shellAliases = { 
	rebuild = "git -C /etc/nixos add -A && sudo nixos-rebuild switch --flake /etc/nixos#nixos";
	vim = "nvim";
};

# dconf for dark theme
programs.dconf.enable = true;

}
