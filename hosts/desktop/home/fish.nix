{ config, pkgs, ... }:

{
programs.fish = {
    enable = true;
    shellAliases = {
    };
    interactiveShellInit = ''
        set fish_greeting
    '';
    functions.zat = ''
      setsid zathura $argv >/dev/null 2>&1 &
      disown
    '';
  };
}
