{ config, pkgs, ... }:

{
programs.keepassxc = {
	enable = true;
	package = pkgs.keepassxc;
	settings = {
		Browser = {Enabled = true;};	
		GUI = {ApplicationTheme = "dark";};
	};
};

# Enabling messagingHosts to use these browsers with keepassxc browser extension
programs.firefox = {
  enable = true;
  nativeMessagingHosts = [ pkgs.keepassxc ];
};

}
