{ inputs, pkgs, ... }:

{
  imports = [
    ./hardware.nix
    ./system.nix
    ../../modules/nixos/network/base.nix
    ../../modules/nixos/network/legacy-wpa.nix
    ../../modules/nixos/network/mihomo.nix
    ../../modules/nixos/network/tailscale.nix
    ../../modules/nixos/hardware/power.nix
    ../../modules/nixos/hardware/nvidia.nix
    ../../modules/nixos/hardware/nvidia-fan.nix
    ../../modules/nixos/desktop/niri.nix
    ../../modules/nixos/desktop/greeter.nix
    ../../modules/nixos/desktop/audio.nix
    ../../modules/nixos/desktop/portal.nix
    ../../modules/nixos/desktop/chinese.nix
    ../../modules/nixos/development/usb.nix
    ../../modules/nixos/development/nix-ld.nix
    ../../modules/nixos/development/ti.nix
    ../../modules/nixos/services/secrets.nix
    ../../modules/nixos/services/smartd.nix
    ../../modules/nixos/services/komari.nix
    ../../modules/nixos/services/virtualization.nix
    ../../modules/nixos/applications.nix
    inputs.nix-flatpak.nixosModules.nix-flatpak
    inputs.agenix.nixosModules.default
    inputs.home-manager.nixosModules.home-manager
  ];

  environment.systemPackages = [ inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-bak";
    extraSpecialArgs = { inherit inputs; };
    users.zikun.imports = [
      inputs.agenix.homeManagerModules.default
      ../../home/home.nix
    ];
  };
}
