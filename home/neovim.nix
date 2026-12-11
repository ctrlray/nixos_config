{ config, pkgs, inputs, ... }:

{
  imports = [ inputs.lazyvim.homeManagerModules.default ];

  programs.neovim = {
    defaultEditor = true;
    vimAlias = true;
  };

  programs.lazyvim = {
    enable = true;

    # Shared lua config (options, ruff). WM-specific theme is added in home/wm/<wm>.nix
    configFiles = ../dotfiles/nvim;

    extras = {
      lang.nix.enable = true;
      lang.python = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
    };
  };
  home.packages = with pkgs; [
    xclip
    ripgrep
    fd
    lazygit
    statix
    nil
    nixfmt
  ];

}
