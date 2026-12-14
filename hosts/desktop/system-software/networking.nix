{ ... }:

{
  # Enable networking
  networking.networkmanager.enable = true;
  users.users."eray".extraGroups = [ "networkmanager" ];
}
