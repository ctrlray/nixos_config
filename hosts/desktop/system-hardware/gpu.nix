{ config, pkgs, ... }:

{
  # Nvidia drivers
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = false;
    branch = "legacy_580";
    forceFullCompositionPipeline = true;
    powerManagement.enable = true;
    modesetting.enable = true;
  };

  # To suppress nvidia warning on Sway
  programs.sway.extraOptions = [ "--unsupported-gpu" ];
}
