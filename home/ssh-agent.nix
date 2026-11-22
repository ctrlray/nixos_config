{ config, pkgs, ... }:

{
services.ssh-agent.enable = true;   # replaces programs.ssh.startAgent

programs.ssh = {
    enable = true;
    matchBlocks."codeberg.org" = {
      identityFile = "~/.ssh/id_ed25519_codeberg";
      addKeysToAgent = "4h";
    };
  };

}
