{
	description = "My NixOS Laptop";
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		flake-parts.url = "github:hercules-ci/flake-parts";
		import-tree.url = "github:vic/import-tree";

		noctalia.url = "github:noctalia-dev/noctalia/cachix";
		umbriel.url = "github:noctalia-dev/umbriel/cachix";
		luciole.url = "github:noctalia-dev/luciole/cachix";

		zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    freesmlauncher.url = "github:FreesmTeam/FreesmLauncher";

    globalprotect-openconnect.url = "github:yuezk/GlobalProtect-openconnect";
	};

	outputs = inputs:
		inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./parts);
}
