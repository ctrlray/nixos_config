# Packages that only the DESKTOP gets. Shared packages: hosts/common/packages.nix
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # development
    rustc
    gcc
    rustup

    # apps
    qutebrowser
    photocraft
    onlyoffice-desktopeditors
    #gromit-mpx # for drawing on screen

    #games
    supertuxkart
  ];

  # Sunshine for sharing screen and audio
  #services.sunshine = {
  #  enable = true;
  #  autoStart = false;
  #  capSysAdmin = true;
  #  openFirewall = true;
  #};
}
