{pkgs, ... }: 
 
{ imports = [
	./keepassxc.nix
	./dark-theme.nix
	./gsimplecal.nix
	./ssh-agent.nix
	];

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

}
