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
