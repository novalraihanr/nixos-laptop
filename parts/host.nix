{ inputs, config, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.modules
  ];

  systems = [ "x86_64-linux" ];

  flake.nixosConfigurations."nixos-laptop" = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      config.flake.modules.nixos.base
      config.flake.modules.nixos.network
      config.flake.modules.nixos.desktop
      config.flake.modules.nixos.dev
      config.flake.modules.nixos.gaming
      config.flake.modules.nixos.apps
      { nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ]; }
      inputs.umbriel.nixosModules.default
      inputs.luciole.nixosModules.default
      inputs.home-manager.nixosModules.home-manager
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs; };
        home-manager.users.neru = {
          imports = [
            config.flake.modules.homeManager.base
            config.flake.modules.homeManager.desktop
            config.flake.modules.homeManager.dev
            config.flake.modules.homeManager.apps
          ];
        };
        home-manager.backupFileExtension = "backup";
      }
    ];
  };
}
