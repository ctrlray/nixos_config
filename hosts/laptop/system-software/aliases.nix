# Aliases only the LAPTOP gets. Shared aliases: hosts/common/aliases.nix
{ ... }:

{
  environment.shellAliases = {
    # Turn the (normally off) ssh server on/off, see ssh.nix
    ssh-on = "sudo systemctl start sshd";
    ssh-off = "sudo systemctl stop sshd";
    ssh-status = "systemctl is-active sshd";
  };
}
