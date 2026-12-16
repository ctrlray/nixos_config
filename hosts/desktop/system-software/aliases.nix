# Aliases only the DESKTOP gets. Shared aliases: hosts/common/aliases.nix
{ ... }:

{
  environment.shellAliases = {
    # Screen sharing, only useful once sunshine is enabled (see packages.nix)
    #share-on = "systemctl --user start sunshine";
    #share-off = "systemctl --user stop sunshine";
  };
}
