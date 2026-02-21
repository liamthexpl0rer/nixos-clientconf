{ inputs, ... }: {

  flake = {
    nixosConfigurations.jlk-gamingpc = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ../hosts/l14m-gamingpc/configuration.nix

        ../nixos/users.nix
        ../nixos/shell.nix
        ../nixos/flatpak.nix
        ../nixos/printers.nix
        ../nixos/star-citizen.nix
      ];
    };

    nixosConfigurations.l14m-laptop = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ../hosts/l14m-laptop/configuration.nix

        ../nixos/users.nix
        ../nixos/shell.nix
        ../nixos/flatpak.nix
        ../nixos/printers.nix
      ];
    };
  };
}
