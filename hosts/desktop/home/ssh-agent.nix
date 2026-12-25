{ config, pkgs, ... }:

{
  services.ssh-agent.enable = true; # replaces programs.ssh.startAgent

  programs.ssh = {
    enable = true;

    settings."github.com codeberg.org" = {
      IdentityFile = "~/.ssh/id_ed25519";
      IdentitiesOnly = true;
      AddKeysToAgent = "4h";
    };
  };

  programs.bash = {
    enable = true;
    initExtra = ''
      export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
    '';
  };
}
