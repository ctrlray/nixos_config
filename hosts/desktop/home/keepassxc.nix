{ config, pkgs, ... }:

{
programs.keepassxc = {
	enable = true;
	package = pkgs.keepassxc;
	settings = {
		Browser = {Enabled = true;};	
		GUI = {
			ApplicationTheme = "dark";
			FontSizeOffset = 3;
			};
		Security = {
			ClearClipboard = true;
			ClearClipboardTimeout= 30;
			};
	};
};

# Enabling messagingHosts to use these browsers with keepassxc browser extension
programs.firefox = {
  enable = true;
  nativeMessagingHosts = [ pkgs.keepassxc ];
};

}
