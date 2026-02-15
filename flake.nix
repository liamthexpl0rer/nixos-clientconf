{
  description = "NixOS configuration";


  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nix-citizen.url = "github:LovingMelody/nix-citizen";
  };

  outputs = { self, nixpkgs, ...}@inputs: {
    nixosConfigurations.jlk-gamingpc = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix

        # Configuring the shell environment
        ./modules/shell.nix

        # Configure and enable declaritive flatpak
        ./modules/flatpak.nix

        # Add printers
        ./modules/printers.nix

        # Installing Star Citizen
        (import ./flake-modules/star-citizen.nix { inherit inputs; }).nixosModules.default
      ];
    };
  };
}
