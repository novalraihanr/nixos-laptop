# AGENTS.md

NixOS flake configuration for a single machine, `laptop`.

## Layout

- `flake.nix`: inputs and the `nixosConfigurations.laptop` output
- `configuration.nix`: imports, hostname, basics, `stateVersion`
- `hardware-configuration.nix`: generated, do not edit
- `modules/*.nix`: one file per feature (desktop, networking, dev, gaming)

## Conventions

- Put settings in the module for their feature. For a new feature, add a module and import it in `configuration.nix`.
- Modules are plain NixOS config. Don't add `enable` options, a `hosts/` folder or frameworks such as flake-parts unless asked.
- Keep changes small and match the existing style.

## Checking changes

- `git add` new files first, or the flake won't see them.
- Run `nixos-rebuild build --flake .#laptop` after every change. It builds without activating.

## Ask first

- Running `nixos-rebuild switch`, `boot` or `test`
- Updating `flake.lock` (`nix flake update`)
- Changing `system.stateVersion`, bootloader, filesystem or user account settings
- Deleting generations or running garbage collection

## Secrets

Never put passwords, tokens or private keys in this repo or in Nix strings. The Nix store is world-readable.
