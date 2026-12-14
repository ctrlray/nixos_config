{ config, pkgs, ... }:

{
programs.zathura = {
    enable = true;
    options = {
    guioptions = "";
    adjust-open = "width";
    page-padding = 0;
    page-gap = 0;
    # colours: home/rice/theme.nix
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
