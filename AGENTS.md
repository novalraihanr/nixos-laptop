# AGENTS.md

NixOS flake with Home Manager for one machine, `nixos-laptop`, user `neru`, located at `/etc/nixos`.

## Goal

Migrate to the dendritic pattern (flake-parts + import-tree) without changing how the system behaves.

## Target layout

- `flake.nix`: inputs, and `mkFlake` over `import-tree ./parts`
- `parts/host.nix`: `nixosConfigurations.nixos-laptop` and the list of features
- `parts/{base,network,desktop,dev,gaming,apps}.nix`: one feature each

Every `.nix` file in `parts/` is a flake-parts module. It defines `flake.modules.nixos.<name>` and/or `flake.modules.homeManager.<name>`. `host.nix` imports `inputs.flake-parts.flakeModules.modules` and sets `systems`.

## Feature mapping

| Part | Sources in `modules/` |
|---|---|
| base | boot, users, storage, maintenance |
| network | networking, firewall, ssh |
| desktop | desktop, home/desktop |
| dev | dev, home/dev, home/shell |
| gaming | gaming |
| apps | home/apps, home/services |

Read every file first, including `configuration.nix`, `home.nix` and both `default.nix` files. Place anything not covered by the table in the best fitting part and say where.

## Steps

1. Work on a `dendritic` branch.
2. Add the `flake-parts` and `import-tree` inputs. Create `host.nix` that reuses the existing module list and `specialArgs`. Build.
3. Move one feature at a time. First have the part import the old files, and remove them from the old `default.nix` in the same change. Build.
4. When all features build, move file contents into the parts and delete the old files.

## Rules

- `git add` new files before building.
- Check every step with `nixos-rebuild build --flake /etc/nixos#nixos-laptop`.
- Don't add, remove or upgrade packages or settings. Don't run `nix flake update`. Locking the two new inputs is fine.
- Keep `hardware-configuration.nix` and both `stateVersion` values unchanged.

## Do not move

- `modules/home/dotfiles/`: symlinks use these absolute paths. Its `.nix` files stay ordinary Home Manager modules.
- `noctalia-settings.toml` is linked by an activation script and written by Noctalia. Don't edit its contents.

## Ask first

- `nixos-rebuild switch`, `boot` or `test`
- Committing or merging

## Secrets

Never put tokens or passwords in this repo.

## Done when

The build succeeds. Compare the result with a build of the original branch using `nix store diff-closures`, and explain any differences.
