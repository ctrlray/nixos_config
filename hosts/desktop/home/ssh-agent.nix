{ config, pkgs, ... }:

{
  services.ssh-agent.enable = true; # replaces programs.ssh.startAgent

  programs.ssh = {
    enable = true;
    matchBlocks."codeberg.org" = {
      identityFile = "~/.ssh/id_ed25519_codeberg";
      identitiesOnly = true;
      addKeysToAgent = "4h";
    };
    matchBlocks."github.com" = {
      identityFile = "~/.ssh/id_ed25519_github";
      identitiesOnly = true;
      addKeysToAgent = "4h";
    };
  };

  programs.bash = {
    enable = true;
    initExtra = ''
      export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
    '';
  };
}
