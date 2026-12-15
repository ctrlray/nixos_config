# SSH server: laptop only. Key-only login, and sshd is OFF by default (never starts at boot).
# Turn it on/off with the aliases below. The firewall port stays open on purpose:
# while sshd is stopped nothing listens on it, so connections are simply refused.
{ lib, ... }:

{
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "eray" ];
    };
  };

  # Do not start sshd at boot
  systemd.services.sshd.wantedBy = lib.mkForce [ ];

  # Public key of device to connect from
  users.users."eray".openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICywDDU1DQaPU/kyOBzL0Ec8qMbvLm1PLffoZehlHLXO eray@desktop"
  ];

  # Merged with the aliases in ../default.nix
  environment.shellAliases = {
    ssh-on = "sudo systemctl start sshd";
    ssh-off = "sudo systemctl stop sshd";
    ssh-status = "systemctl is-active sshd";
  };
}
