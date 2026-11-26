{ config, pkgs, ... }:

{
programs.fish = {
    enable = true;
    shellAliases = {
    };
    interactiveShellInit = ''
        set fish_greeting
    '';
  };
}
