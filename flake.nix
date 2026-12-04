{
  description = "NixOS configuration with Noctalia";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    quickshell = {
      url = "github:outfoxxed/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Warning: Noctalia v5 moved to github:noctalia-dev/noctalia and uses a
    # different native TOML configuration model. This setup intentionally stays
    # on the last v4 release because the v5 visual result is not yet a suitable
    # replacement for the existing v4 shell configuration.
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell/v4.7.7";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/latest";

    agenix.url = "github:ryantm/agenix";

    codex.url = "github:openai/codex";
    codex.inputs.nixpkgs.follows = "nixpkgs";
  };


  outputs = inputs@{ self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      nixosConfigurations.forge = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs self; };
        modules = [ ./hosts/forge ];
      };

      devShells.${system}.default = import ./devshells/python.nix { inherit pkgs; };
    };
}
