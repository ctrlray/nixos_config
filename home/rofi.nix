{ config, pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    font = "JetBrainsMono Nerd Font 20";
    theme = ./rofi-theme.rasi;

    extraConfig = {
      modi = "drun,run";
      show-icons = true;
      display-drun = "";
      drun-display-format = "{name}";
    };
  };
}
