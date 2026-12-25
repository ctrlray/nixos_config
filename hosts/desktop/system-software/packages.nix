# Packages that only the DESKTOP gets. Shared packages: hosts/common/packages.nix
{ pkgs, inputs, ... }:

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
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
  ];

}
