{ config, pkgs, ... }:

{
programs.zathura = {
    enable = true;
    options = {
    guioptions = "";
    adjust-open = "width";
    page-padding = 0;
    page-gap = 0;
    default-bg = "#1a1026d9";
    recolor-darkcolor = "#e0d8f0";
    recolor-lightcolor = "#1a1026";
    recolor-keephue = true;
    selection-clipboard = "clipboard";
    scroll-step = 100;
    font = "JetBrainsMono Nerd Font 10";
    window-title-basename = true;
  };
  mappings = {
    "b" = "scroll full-up";
    "<Space>" = "scroll full-down";
  };
  };
}
