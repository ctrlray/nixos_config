{ config, pkgs, ... }:

{
# Custom mouse pointer
home.pointerCursor = {
 	enable = true;	
    #name = "Posy_Cursor";
    #package = pkgs.posy-cursors;
  name = "Adwaita";
  package = pkgs.adwaita-icon-theme;
	size = 40;
	x11.enable = true;
	gtk.enable = true;
  };

}
