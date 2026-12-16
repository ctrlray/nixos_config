# Packages that only the LAPTOP gets. Shared packages: hosts/common/packages.nix
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libreoffice
    splix
    libqalculate
    tldr
    rustdesk-flutter
    xournalpp
    peaclock
    mupdf
    python314Packages.adblock

    # Used by the bar and the keys of this machine (home/bar, hosts/laptop/home/session.nix)
    brightnessctl # backlight keys + bar
    clipman # clipboard manager
    ddcutil # change external monitor brightness
  ];

  # Yazi file manager
  programs.yazi.enable = true;

  # Flatpak
  services.flatpak.enable = true;
}
