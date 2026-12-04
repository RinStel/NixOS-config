# NixOS-config

Personal NixOS configuration for `forge`, using Niri, Noctalia and Home Manager.

- `flake.nix`: inputs and system/development-shell outputs.
- `hosts/forge/`: host entry, hardware and machine-specific settings.
- `modules/nixos/`: system services, desktop infrastructure, drivers and development permissions.
- `home/`: Home Manager and user-level applications/settings.
- `dotfiles/`: native application configuration files.
- `secrets/`: agenix encrypted files and recipient policy.
- `devshells/`: development environments.

Modules are imported explicitly; new files do not enable themselves. Keep both stateVersion values unchanged when updating inputs.

```sh
sudo nixos-rebuild switch --flake .#forge
```

## Noctalia migration

Noctalia v5.6.0 now uses `home/modules/desktop/noctalia/config.toml`; the old JSON files are reference only. v5's Settings GUI writes runtime overrides to `~/.local/state/noctalia/settings.toml`. Back up that file before resetting any pre-existing v5 overrides. Select the original wallpaper in the new wallpaper panel on first launch; the old repository stored a directory, not the selected image.

The v5 theme uses the closest supported wallpaper-derived palette, not a pixel-identical v4 rainbow palette. Desktop widget coordinates are approximate. Clipper and network-indicator are replaced with native widgets; screen recorder and translator use official v5 plugins. Animated mpvpaper wallpaper and other unmatched v4 plugins are not enabled automatically. Kitty now includes `themes/noctalia.conf`.

The existing `flake.lock` still needs to be regenerated on a Nix host after this input change:

```sh
nix flake update
sudo nixos-rebuild switch --flake .#forge
```

Log out and back in to start the new shell (do not run v4 and v5 simultaneously). Commit the resulting `flake.lock` once the update succeeds.
