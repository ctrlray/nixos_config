# Hardware settings that are the same on both machines: sound, keyboard layout, mouse,
# bluetooth, printer. Machine-specific hardware (GPU, disks, ...) is in hosts/<host>/system-hardware/.
{ pkgs, ... }:

{
  # Sound with pipewire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Keyboard layout (console + X11; Wayland WMs set it in their own config)
  console.keyMap = "de";
  services.xserver.xkb = {
    layout = "de";
    variant = "";
  };

  # Turn off mouse accel (touchpads are not affected)
  services.libinput = {
    enable = true;
    mouse = {
      accelProfile = "flat";
      accelSpeed = "0";
    };
  };

  # Bluetooth (a host can add settings, e.g. the laptop's powerOnBoot = false)
  hardware.bluetooth.enable = true;

  # Samsung USB printer
  services.printing = {
    enable = true;
    drivers = [ pkgs.splix ];
  };
  hardware.printers.ensurePrinters = [
    {
      name = "Samsung_ML-2160";
      deviceUri = "usb://Samsung/ML-2160%20Series?serial=5A00360054005600420038004700430041004600300030004100500057000000";
      model = "samsung/ml2160.ppd";
      ppdOptions = {
        PageSize = "A4";
      };
    }
  ];
}
