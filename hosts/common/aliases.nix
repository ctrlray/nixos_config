# Shell aliases on BOTH machines. Machine-only aliases: hosts/<host>/system-software/aliases.nix
{ config, ... }:

{
  environment.shellAliases = {
    # git add + rebuild this machine (the repo folder must be owned by your user, not root)
    rebuild = "git -C /etc/nixos add -A && sudo nixos-rebuild switch --flake /etc/nixos#${config.networking.hostName}";
    nix-search = "nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history";
  };
}
