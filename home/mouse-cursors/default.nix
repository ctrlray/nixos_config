{pkgs, ... }: 
 
{ imports = [
  ./mouse-pointer.nix
	];

home.stateVersion = "26.05";  # set to your install-time release and never change it

programs.git.enable = true;

}
