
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
        ./hosts/thinkpad/configuration.nix # Main config file
	./modules/linux # Linux system modules ==========================================> | System modules and home-manager
	./modules/common # Common system modules ========================================> | modules are stored in separate
        inputs.home-manager.nixosModules.default # Home Manager                            | directories under modules/[platform]
	inputs.stylix.nixosModules.stylix # Stylix                                         
      ];
    };

    # Macbook Darwin Configuration
    darwinConfigurations.macbook = nix-darwin.lib.darwinSystem {
      specialArgs = {inherit self;};
      modules = [
        ./hosts/macbook/configuration.nix # Main config file
	./modules/darwin/system # Darwin system modules =================================> | System modules and home-manager
	./modules/common/system # Common system modules =================================> | modules are stored in separate
	home-manager.darwinModules.home-manager # Home Manager                             | directories under modules/[platform]
        { home-manager.useGlobalPkgs = true; home-manager.useUserPackages = true; home-manager.users.ava = import ./hosts/macbook/home.nix;}
        nix-homebrew.darwinModules.nix-homebrew # Nix Homebrew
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
