{ pkgs, ... }:
let
  purplePixelNeon = pkgs.stdenvNoCC.mkDerivation {
    pname = "purple-pixel-neon-cursor";
    version = "1.0";
    src = ./custom-PurplePixelNeon;   # path relative to this .nix file
    dontBuild = true;
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/icons/custom-PurplePixelNeon
      cp -a . $out/share/icons/custom-PurplePixelNeon
      runHook postInstall
    '';
    
  };
in
{
  home.pointerCursor = {
    enable = true;
    name = "custom-PurplePixelNeon";   # must match the folder name / Name= in index.theme
    package = purplePixelNeon;
    size = 48;
    x11.enable = true;
    gtk.enable = true;
  };
}
