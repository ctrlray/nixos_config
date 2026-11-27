{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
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
	ungoogled-chromium
	flameshot
	vscodium
	firefox
	clipmenu
	ddcutil
	gsimplecal
	gammastep
	yad
	joplin-desktop
	signal-desktop
	telegram-desktop
	python314
	python314Packages.pip
	libreoffice
	anki-bin
	_7zz
	stretchly
	thunderbird
	gimp
	vulnix
	rustc
	gcc
	rustup
  obs-studio
    #gromit-mpx # for drawing on screen
  ];
# Ly
services.displayManager.ly.enable = true;

# Qtile
services.xserver = {
	enable = true;
	windowManager.qtile.enable = true;
};

# Clipmenu
services.clipmenu = {
	enable = true;
	package = pkgs.clipmenu;
};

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

# Jetbrains Mono Font
fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

# dconf (for dark theme)
programs.dconf.enable = true;

# direnv
programs.direnv = {
  enable = true;
  nix-direnv.enable = true;
};

# OpenRGB
services.hardware.openrgb.enable = true;

# i2c for ddcutil/change monitor brightness
hardware.i2c.enable = true;

# Localsend
programs.localsend.enable = true;

}
