# Packages installed on BOTH machines.
# Only for one machine? Put it in hosts/<host>/system-software/packages.nix instead.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # command line
    btop
    fastfetch
    git
    tree
    gnupg
    ffmpeg
    _7zz
    yt-dlp
    alsa-utils

    # browsers (firefox: programs.firefox in services.nix)
    librewolf
    ungoogled-chromium

    # apps
    keepassxc
    thunderbird
    joplin-desktop
    signal-desktop
    telegram-desktop
    anki-bin
    gimp
    vscodium
    stretchly
    mpv
    pavucontrol
    flameshot

    # used by the window managers and the bar (home/wm, home/bar)
    dunst
    gammastep # night light
    yad # night light slider

    # python (per-project environments: pyinit, see pyinit.nix)
    python314
    python314Packages.pip
  ];

  # Nerd font: used by waybar, kitty, the launchers and the rice
  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
}
