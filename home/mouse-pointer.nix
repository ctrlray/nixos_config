{ config, pkgs, ... }:

{
# Custom mouse pointer
home.pointerCursor = {
 	enable = true;	
	name = "Posy_Cursor";
	package = pkgs.posy-cursors;
	size = 48;
	x11.enable = true;
	gtk.enable = true;
  };

}
