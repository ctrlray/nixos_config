{ pkgs, ... }: {
  home.stateVersion = "26.05";  # set to your install-time release and never change it
  programs.git.enable = true;

  # Pointer
  home.pointerCursor = {
 	enable = true;	
	name = "Posy_Cursor";
	package = pkgs.posy-cursors;
	size = 48;
	x11.enable = true;
	gtk.enable = true;
  };

  # Dark theme settings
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

programs.keepassxc = {
	enable = true;
	package = pkgs.keepassxc;
	settings = {
		GUI = {ApplicationTheme = "dark";};
	};
};

}
