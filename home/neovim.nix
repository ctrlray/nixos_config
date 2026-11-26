{ config, pkgs, inputs, ... }:

{
  imports = [ inputs.lazyvim.homeManagerModules.default ];

  programs.neovim = {
    defaultEditor = true;
    vimAlias = true;
  };

  programs.lazyvim = {
    enable = true;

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
    #gcc
  ];

}
