{ inputs, ... }: {

  flake = {
    nixosConfigurations.jlk-gamingpc = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ../configuration.nix

        ../modules/shell.nix
        ../modules/flatpak.nix
        ../modules/printers.nix
        ../modules/star-citizen.nix
      ];
    };
  };
}
