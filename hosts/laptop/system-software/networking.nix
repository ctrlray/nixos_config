# Network: laptop only (the desktop does not use NetworkManager).
{ ... }:

{
  # Enable networking
  networking.networkmanager.enable = true;
  programs.nm-applet.enable = true; # tray icon, started by hosts/laptop/home/sway-host.nix
  users.users."eray".extraGroups = [ "networkmanager" ];

  # eduroam (TH Nürnberg). The password is asked by NetworkManager (password-flags = 1).
  networking.networkmanager.ensureProfiles.profiles.eduroam = {
    connection = {
      id = "eduroam";
      type = "wifi";
    };
    wifi = {
      mode = "infrastructure";
      ssid = "eduroam";
    };
    wifi-security.key-mgmt = "wpa-eap";
    "802-1x" = {
      eap = "peap;";
      phase2-auth = "mschapv2";
      anonymous-identity = "anonymous@th-nuernberg.de";
      identity = "duelgerer101786@th-nuernberg.de";
      ca-cert = "${../certificates/HARICA-TLS-Root-2021-RSA.pem}";
      password-flags = "1";
    };
    ipv4.method = "auto";
    ipv6.method = "auto";
  };
}
