{
  description = "NixOS config for my desktop and my laptop";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-kernel.url = "github:NixOS/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f"; # desktop only (pinned kernel)
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs"; # use the same nixpkgs, avoid duplicates
    };
    disko = {
      # declarative partitioning (hosts/<host>/disko.nix)
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lazyvim.url = "github:pfassina/lazyvim-nix";
    pixel-cursor = {
      url = "github:ctrlray/pixel-cursor";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    freesmlauncher = {
      url = "github:FreesmTeam/FreesmLauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      # One machine = one folder in hosts/. Its system config is hosts/<host>/default.nix,
      # its Home Manager config is hosts/<host>/home/default.nix. Both import the shared
      # parts (hosts/common for the system, home/ for Home Manager).
      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/${host}
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              # existing files in the way get renamed to *.bak instead of failing the build
              home-manager.backupFileExtension = "bak";
              home-manager.users.eray = import ./hosts/${host}/home;
              home-manager.extraSpecialArgs = { inherit inputs; };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        desktop = mkHost "desktop";
        laptop = mkHost "laptop";
      };
    };
}
