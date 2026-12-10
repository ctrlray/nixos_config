{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    fastfetch
    git
    keepassxc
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
  systemd.user.services.clipmenu.environment.CM_SELECTIONS = "clipboard";

  # Picom
  services.picom = {
    enable = true;
    package = pkgs.picom-pijulius; # fork with animations
    backend = "glx";
    vSync = true;
    shadow = true;
    shadowOpacity = 0.5;
    settings = {
      corner-radius = 0;
      shadow-radius = 14;
      shadow-color = "#8b5cf6";
      # pijulius stuff following:
      animations = true;
      animation-stiffness = 100.0; # higher = faster
      animation-dampening = 15.0; # higher = less bounce
      animation-window-mass = 1.0; # lower = snappier
      animation-clamping = true;
      animation-for-open-window = "fly-in";
      animation-for-unmap-window = "zoom"; # close animation, delete this line if you only want open
      fade = true;
      fadeDelta = 8;
      fadeSteps = [
        0.05
        0.06
      ];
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
