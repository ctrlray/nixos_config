# Network: laptop only (the desktop does not use NetworkManager).
{ ... }:

{
  # Enable networking
  networking.networkmanager.enable = true;
  programs.nm-applet.enable = true; # tray icon, started by hosts/laptop/home/sway-host.nix
  users.users."eray".extraGroups = [ "networkmanager" ];

  # eduroam (TH Nürnberg).
  #
  # ONE-TIME SETUP per machine (the identity is NOT stored in this repo):
  #   1. Create the file with your eduroam identity, BEFORE the first rebuild:
  #        sudo mkdir -p /etc/secrets
  #        sudo sh -c 'echo "EDUROAM_IDENTITY=your-login@th-nuernberg.de" > /etc/secrets/eduroam.env'
  #        sudo chmod 600 /etc/secrets/eduroam.env
  #   2. Rebuild. NetworkManager fills $EDUROAM_IDENTITY into the profile below.
  #   3. Connect to eduroam. NetworkManager asks for the password once and stores it
  #      in the keyring (password-flags = 1).
  #
  # If you create the file after a rebuild, apply it with:
  #   sudo systemctl restart NetworkManager-ensure-profiles
  #
  # After a reinstall or on a new machine: repeat step 1.
  networking.networkmanager.ensureProfiles.environmentFiles = [
    "/etc/secrets/eduroam.env"
  ];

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
      identity = "$EDUROAM_IDENTITY"; # comes from /etc/secrets/eduroam.env
      ca-cert = "${../certificates/HARICA-TLS-Root-2021-RSA.pem}";
      password-flags = "1";
    };
    ipv4.method = "auto";
    ipv6.method = "auto";
  };
}
