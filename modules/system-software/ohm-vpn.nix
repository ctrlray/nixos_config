# Usage in configuration.nix:
#   imports = [ ./ohm-vpn.nix ];
#   By default this is set to true in this file. You can still turn it off by setting it to false in configuration.nix: services.ohmVpn.enable = true;
#
# Connect:     ohm-vpn-connect                (prompts for your my.ohm username)
#              ohm-vpn-connect USERNAME       (pass the username directly)
#              OHM_VPN_USER=USERNAME ohm-vpn-connect
# Disconnect:  ohm-vpn-disconnect
# Status:      ohm-vpn-status                 (exit code 0 = connected, 1 = not)
#
# By default the connection goes to the background once you have logged in,
# so you can close the terminal afterwards. To keep it attached to the
# terminal instead (Ctrl+C disconnects), add --foreground:
#   ohm-vpn-connect USERNAME --foreground
#
# Any other options are passed on to openconnect, e.g. --verbose.
# Background logs: journalctl -t openconnect

{ config, lib, pkgs, ... }:

let
  cfg = config.services.ohmVpn;
  server = "vpn.ohmportal.de";
  pidfile = "/run/ohm-vpn.pid";
  sudo = "/run/wrappers/bin/sudo"; # setuid wrapper; pkgs.sudo from the store does not work

  # Sets $pid and $running (1/0). The cmdline check guards against a stale
  # pid file whose PID has been reused by an unrelated process.
  findPid = ''
    pid=$(cat ${pidfile} 2>/dev/null || true)
    if [ -n "$pid" ] && grep -qsa openconnect "/proc/$pid/cmdline"; then
      running=1
    else
      running=0
    fi
  '';

  connectScript = pkgs.writeShellApplication {
    name = "ohm-vpn-connect";
    runtimeInputs = [ pkgs.coreutils pkgs.gnugrep ];
    text = ''
      ${findPid}
      if [ "$running" -eq 1 ]; then
        echo "VPN is already connected (PID $pid). Run ohm-vpn-disconnect first." >&2
        exit 1
      fi

      user="''${OHM_VPN_USER:-}"

      # First argument without a leading dash = username
      if [ $# -gt 0 ] && [[ "$1" != -* ]]; then
        user="$1"
        shift
      fi

      if [ -z "$user" ]; then
        read -rp "my.ohm username: " user
      fi

      if [ -z "$user" ]; then
        echo "No username given." >&2
        exit 1
      fi

      foreground=0
      extra=()
      for arg in "$@"; do
        if [ "$arg" = "--foreground" ]; then
          foreground=1
        else
          extra+=("$arg")
        fi
      done

      cmd=(
        ${sudo} ${pkgs.openconnect}/bin/openconnect
        --protocol=gp
        --no-dtls
        --user="$user"
        --pid-file=${pidfile}
        "''${extra[@]}"
      )

      echo "Connecting to ${server} as $user ..."

      if [ "$foreground" -eq 1 ]; then
        exec "''${cmd[@]}" ${server}
      fi

      # openconnect asks for the password in this terminal, then detaches.
      "''${cmd[@]}" --background --syslog ${server}
      echo "Connected in the background. Check with ohm-vpn-status, disconnect with ohm-vpn-disconnect."
    '';
  };

  disconnectScript = pkgs.writeShellApplication {
    name = "ohm-vpn-disconnect";
    runtimeInputs = [ pkgs.coreutils pkgs.gnugrep ];
    text = ''
      ${findPid}
      if [ "$running" -eq 0 ]; then
        echo "VPN not connected."
        exit 0
      fi

      echo "Disconnecting ..."
      # SIGINT = clean shutdown (routes and DNS are restored)
      ${sudo} ${pkgs.coreutils}/bin/kill -INT "$pid"

      for _ in $(seq 1 50); do
        if [ ! -d "/proc/$pid" ]; then
          echo "Disconnected."
          exit 0
        fi
        sleep 0.1
      done
      echo "openconnect is still shutting down." >&2
      exit 1
    '';
  };

  statusScript = pkgs.writeShellApplication {
    name = "ohm-vpn-status";
    runtimeInputs = [ pkgs.coreutils pkgs.gnugrep ];
    text = ''
      ${findPid}
      if [ "$running" -eq 1 ]; then
        echo "VPN active (openconnect PID $pid)."
      else
        echo "VPN not connected."
        exit 1
      fi
    '';
  };
in
{
  options.services.ohmVpn = {
    enable = lib.mkEnableOption "VPN access to TH Nürnberg (${server}) via openconnect";

    withNetworkManager = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Additionally install the NetworkManager plugin for openconnect.
        According to the official instructions, the GUI is unsuitable on KDE
        (--no-dtls cannot be set); on GNOME it only works if
        "Disable UDP (DTLS and ESP)" is enabled there. For ${server}
        the CLI variant (ohm-vpn-connect) is therefore recommended.
      '';
    };
  };

 config = lib.mkMerge [
  { services.ohmVpn.enable = lib.mkDefault true; }

  (lib.mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.openconnect
      connectScript
      disconnectScript
      statusScript
    ];

    networking.networkmanager.plugins =
      lib.mkIf (config.networking.networkmanager.enable && cfg.withNetworkManager)
        [ pkgs.networkmanager-openconnect ];
  })
];
}
