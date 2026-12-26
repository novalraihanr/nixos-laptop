{
	description = "My NixOS Laptop";
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		noctalia.url = "github:noctalia-dev/noctalia/cachix";
		umbriel.url = "github:noctalia-dev/umbriel/cachix";
		luciole.url = "github:noctalia-dev/luciole/cachix";

		zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    freesmlauncher.url = "github:FreesmTeam/FreesmLauncher";
	};

	outputs = inputs@{nixpkgs, nix-cachyos-kernel, home-manager, ... }: {
		nixosConfigurations."nixos-laptop" = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
				{ nixpkgs.overlays = [ nix-cachyos-kernel.overlay ]; }
				inputs.umbriel.nixosModules.default
				inputs.luciole.nixosModules.default
				home-manager.nixosModules.home-manager {
					home-manager.useGlobalPkgs = true;
					home-manager.useUserPackages = true;
					home-manager.extraSpecialArgs = { inherit inputs; };
					home-manager.users.neru = import ./home.nix;
					home-manager.backupFileExtension = "backup";
				}
			];
		};
	};
}
