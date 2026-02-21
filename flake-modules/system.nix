{ inputs, ... }: {

  flake = {
    nixosConfigurations.jlk-gamingpc = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ../hosts/l14m-gamingpc/configuration.nix

        ../modules/users.nix
        ../modules/shell.nix
        ../modules/flatpak.nix
        ../modules/printers.nix
        ../modules/star-citizen.nix
      ];
    };

    nixosConfigurations.l14m-laptop = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ../hosts/l14m-laptop/configuration.nix

        ../modules/users.nix
        ../modules/shell.nix
        ../modules/flatpak.nix
        ../modules/printers.nix
      ];
    };
  };
}
