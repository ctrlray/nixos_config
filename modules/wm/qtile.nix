# Active only when my.wm = "qtile". Rofi lives in home/wm/qtile.nix.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  # colours of the active rice (palette lives in the Home Manager config)
  rice = config.home-manager.users.eray.my.rice.palette;
in
{
  config = lib.mkIf (config.my.wm == "qtile") {
    services.xserver = {
      enable = true;
      windowManager.qtile.enable = true;
    };

    environment.systemPackages = with pkgs; [
      feh
      clipmenu
    ];

    services.clipmenu = {
      enable = true;
      package = pkgs.clipmenu;
    };
    systemd.user.services.clipmenu.environment.CM_SELECTIONS = "clipboard";

    services.picom = {
      enable = true;
      package = pkgs.picom-pijulius; # fork with animations
      backend = "glx";
      vSync = true;
      shadow = true;
      shadowOpacity = 0.5;
      settings = {
        corner-radius = 0;
        shadow-radius = 14;
        shadow-color = rice.accent;
        # pijulius stuff following:
        animations = true;
        animation-stiffness = 100.0; # higher = faster
        animation-dampening = 15.0; # higher = less bounce
        animation-window-mass = 1.0; # lower = snappier
        animation-clamping = true;
        animation-for-open-window = "fly-in";
        animation-for-unmap-window = "zoom"; # close animation, delete this line if you only want open
        fade = true;
        fadeDelta = 8;
        fadeSteps = [
          0.05
          0.06
        ];
      };
    };

    programs.i3lock.enable = true;
    programs.xss-lock = {
      enable = true;
      extraOptions = [ "--transfer-sleep-lock" ];
      lockerCommand = "${pkgs.i3lock}/bin/i3lock --nofork --color=${lib.removePrefix "#" rice.overlay}";
    };

    services.xserver.serverFlagsSection = ''
      Option "BlankTime" "0"
      Option "StandbyTime" "0"
      Option "SuspendTime" "0"
      Option "OffTime" "30"
    '';

    systemd.user.services.xidlehook = {
      description = "Suspend when idle";
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      serviceConfig = {
        ExecStart = ''
          ${pkgs.xidlehook}/bin/xidlehook \
            --not-when-audio --not-when-fullscreen \
            --timer 7200 '${pkgs.systemd}/bin/systemctl suspend' ""
        '';
        Restart = "on-failure";
      };
    };
  };
}
