{ config, pkgs, ... }:

{
  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
  };

  qt = {
  	enable = true;
  	platformTheme.name = "adwaita";   # Qt follows the GTK theme
  	style.name = "adwaita-dark";
  	style.package = [pkgs.adwaita-qt pkgs.adwaita-qt6];
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

}
