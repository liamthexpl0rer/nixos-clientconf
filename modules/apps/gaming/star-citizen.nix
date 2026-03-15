{ inputs, ... }: {

  flake.modules.nixos.star-citizen = {
    imports = [
      inputs.nix-citizen.nixosModules.default
    ];

    # Cachix setup
    nix.settings = {
      substituters = ["https://nix-citizen.cachix.org"];
      trusted-public-keys = ["nix-citizen.cachix.org-1:lPMkWc2X8XD4/7YPEEwXKKBg+SVbYTVrAaLA2wQTKCo="];
    };

    programs.rsi-launcher = {
      # Enables the star citizen module
      enable = true;

      location = "/mnt/outsource/exthome/Games/star-citizen/";

      # Additional commands before the game starts
      preCommands = ''
        export DXVK_HUD=compiler;
        export MANGO_HUD=1;
      '';
    };
    nixpkgs.config.allowUnfree = true;
  };
}
