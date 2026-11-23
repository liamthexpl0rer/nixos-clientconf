{ inputs, ... }: {

  flake.modules.nixos.star-citizen = { pkgs, ... }: {
    imports = [
      inputs.nix-citizen.nixosModules.default
    ];

    # Cachix setup
    nix.settings = {
      extra-substituters = [ "https://nix-citizen.cachix.org" ];
      extra-trusted-public-keys = [
        "nix-citizen.cachix.org-1:lPMkWc2X8XD4/7YPEEwXKKBg+SVbYTVrAaLA2wQTKCo="
      ];
    };

    # Configure swap
    swapDevices = [
      {
        device = "/var/lib/swapfile";
        size = 8 * 1024; # 8 GiB
      }
    ];
    zramSwap.enable = true;

    # Enables the star citizen module
    programs.rsi-launcher = {
      enable = true;
      location = "/mnt/outsource/exthome/Games/star-citizen/";
      umu.enable = true;

      # Use wine-astral from cache rather than building it locally
      includeOverlay = false;

      # Additional commands before the game starts
      preCommands = ''
        export DXVK_HUD=compiler;
        export MANGO_HUD=1;
      '';
    };
    nixpkgs.config.allowUnfree = true;

    # Set udev rules
    services.udev.extraRules = ''
      KERNEL=="hidraw*", ATTRS{idVendor}=="0738", MODE="0660", TAG+="uaccess"
    '';
  };
}
