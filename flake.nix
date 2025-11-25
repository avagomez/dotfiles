
{
  description = "My Nix flake :)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };



  outputs = { self, nixpkgs, nix-darwin, nix-homebrew, home-manager, ... }@inputs: {
    # Thinkpad NixOS Configuration
    nixosConfigurations.thinkpad = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/thinkpad/configuration.nix
	./modules/linux/nix
	./modules/common/nix
        inputs.home-manager.nixosModules.default
	inputs.stylix.nixosModules.stylix
      ];
    };
    # Macbook Darwin Configuration
    darwinConfigurations.macbook = nix-darwin.lib.darwinSystem {
      modules = [
        ./hosts/macbook/configuration.nix
	./modules/darwin/nix
	./modules/common/nix
	nix-homebrew.darwinModules.nix-homebrew 
	{
	  nix-homebrew = {
            enable = true;
	    enableRosetta = true;
	    user = "ava";
	    autoMigrate = true;
	  };
	}
      ];
    };

  };
}
