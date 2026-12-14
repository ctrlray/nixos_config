{ config, pkgs, ... }:

{
# Enable sound with pipewire.
services.pulseaudio.enable = false;
security.rtkit.enable = true;
services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
	};

# Configure console keymap
console.keyMap = "de";

# Configure keymap in X11
services.xserver.xkb = {
	layout = "de";
	variant = "";
	};

# Turn off mouse accel
services.libinput = {
  enable = true;
  mouse = {
    accelProfile = "flat";
    accelSpeed = "0";
  };
};


}
