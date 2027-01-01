{
  description = "Bowen's Nix Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    nixvim.url = "github:nix-community/nixvim";
    spotatui.url = "github:LargeModGames/spotatui";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nix-darwin,
      nix-homebrew,
      nixpkgs,
      home-manager,
      nixvim,
      spotatui,
    }:
    {
      darwinConfigurations."macdonels" = nix-darwin.lib.darwinSystem {
        modules = [
          ./configurations/macdonels/configuration.nix

          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.sharedModules = [ nixvim.homeModules.nixvim ];
            home-manager.extraSpecialArgs = { inherit spotatui; };
            home-manager.users.bowen = import ./bowen/home.nix;
          }

          nix-homebrew.darwinModules.nix-homebrew
          {
            nix-homebrew = {
              enable = true;
              enableRosetta = true;
              user = "bowen";
            };
          }

          ./bowen/homebrew.nix
        ];
      };
    };
}
