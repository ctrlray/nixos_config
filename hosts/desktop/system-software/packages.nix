{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    fastfetch
    git
    keepassxc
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
    ddcutil
    gsimplecal
    gammastep
    yad
    joplin-desktop
    signal-desktop
    telegram-desktop
    python314
    python314Packages.pip
    anki-bin
    _7zz
    stretchly
    thunderbird
    gimp
    rustc
    gcc
    rustup
    obs-studio
    photocraft
    onlyoffice-desktopeditors
    qutebrowser
    ffmpeg
    tree
    gnupg
    #gromit-mpx # for drawing on screen
  ];
  # Ly
  services.displayManager.ly.enable = true;

  # NOTE: anything that belongs to one specific window manager (qtile's X11
  # tools like picom, clipmenu, feh, i3lock, ...) lives in modules/wm/<wm>.nix.
  # This file is only for things that every WM should have.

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

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  # Sunshine for sharing screen and audio
  #services.sunshine = {
  #  enable = true;
  #  autoStart = false;
  #  capSysAdmin = true;
  #  openFirewall = true;
  #};
}
