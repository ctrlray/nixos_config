{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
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

# Nvidia drivers
hardware.graphics.enable = true;
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia = {
	open = false;
	branch = "legacy_580";
	forceFullCompositionPipeline = true;
	};

# Configure keymap in X11
services.xserver.xkb = {
	layout = "de";
	variant = "";
	};

# Configure console keymap
console.keyMap = "de";

# Enable CUPS to print documents.
services.printing.enable = true;

# Enable sound with pipewire.
services.pulseaudio.enable = false;
security.rtkit.enable = true;
services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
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

  # List packages installed in system profile. To search, run:
  environment.systemPackages = with pkgs; [
 	neovim
	btop
	fastfetch
	git
	keepassxc
	kitty
	rofi
	feh
	dunst
	librewolf
	mpv
	yt-dlp
	pavucontrol
	alsa-utils
	chromium
	posy-cursors
  ];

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

# Mouse cursor
environment.variables = {
	XCURSOR_THEME = "Posy_Cursor";
	XCURSOR_SIZE  = "48";
};

# Turn off mouse accel
services.libinput = {
  enable = true;
  mouse = {
    accelProfile = "flat";
    accelSpeed = "0";
  };
};

# Flakes
nix.settings.experimental-features = [ "nix-command" "flakes" ];

}
