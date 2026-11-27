{ pkgs, ... }:
{
  programs.i3lock.enable = true;
  programs.xss-lock = {
    enable = true;
    extraOptions = [ "--transfer-sleep-lock" ];
    lockerCommand = "${pkgs.i3lock}/bin/i3lock --nofork --color=2a1a4a";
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
}
