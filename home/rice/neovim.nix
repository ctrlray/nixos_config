# Neovim colours of the active rice. Separate from theme.nix because it needs the lazyvim
# Home Manager module, which only machines that use LazyVim import (hosts/desktop/home/neovim.nix).
# Machines without it (the laptop) skip this file's content, instead of failing with
# "option programs.lazyvim does not exist".
{
  config,
  options,
  lib,
  ...
}:
let
  p = config.my.rice.palette;

  # neovim: palette as a lua table, put in front of the rice's colorscheme.lua
  luaPalette =
    "local p = {\n"
    + lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "  ${k} = \"${v}\",") p)
    + "\n}\n\n";
  nvimTheme = ../../dotfiles/nvim-themes + "/${config.my.rice.name}/colorscheme.lua";
in
{
  # Syntax mapping is per rice in dotfiles/nvim-themes/<rice>/
  # optionalAttrs (not mkIf): with mkIf the definition would still exist and the module
  # system would complain about the missing option. Here it is simply not there.
  config = lib.optionalAttrs (options.programs ? lazyvim) {
    programs.lazyvim.plugins.colorscheme = luaPalette + builtins.readFile nvimTheme;
  };
}
