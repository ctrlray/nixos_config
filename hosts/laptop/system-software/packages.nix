{ pkgs, ... }:

{
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    librewolf
    libreoffice
    joplin-desktop
    keepassxc
    signal-desktop
    telegram-desktop
    splix
    libqalculate
    git
    btop
    mpv
    yt-dlp
    anki
    _7zz
    neovim
    tldr
    fastfetch
    rustdesk-flutter
    xournalpp
    stretchly
    thunderbird
    peaclock
    mupdf
    #qutebrowser
    pavucontrol
    gimp
    python314
    python314Packages.adblock
    gammastep
    vscodium
    chromium

    # Used by the sway config / waybar of this machine (home/wm/sway/config, hosts/laptop/home/)
    brightnessctl # backlight keys + bar
    flameshot # Print key
    clipman # clipboard manager
    ddcutil # change external monitor brightness
  ];

  # Ly as display manager
  services.displayManager.ly.enable = true;

  # Nerd font: used by waybar, tofi and the rice
  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  # Install firefox.
  programs.firefox.enable = true;

  # Yazi file manager
  programs.yazi.enable = true;

  # OpenRGB
  services.hardware.openrgb.enable = true;

  # Localsend
  programs.localsend.enable = true;

  # OBS
  programs.obs-studio.enable = true;

  # Flatpak
  services.flatpak.enable = true;

  # Neovim as default editor
  programs.neovim.defaultEditor = true;
}
