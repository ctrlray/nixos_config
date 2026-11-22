{ config, pkgs, ... }:

{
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
	ungoogled-chromium
	posy-cursors
	mupdf
	flameshot
	vscodium
  ];
}
