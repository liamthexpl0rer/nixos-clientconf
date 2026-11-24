{
  flake = {
    meta.users.jlk = {
      git = {
        email = "liamthexpl0rer@l14mx.de";
        username = "liamthexpl0rer";
        signingkey = "6DF02F41092A9B30";
      };
    };

    modules.nixos.jlk =
      {
        pkgs,
        config,
        lib,
        ...
      }:
      {
        # Create user
        users.users.jlk = {
          isNormalUser = true;
          description = "L14m";
          extraGroups = [
            "wheel"
          ]
          ++ lib.optional config.networking.networkmanager.enable "networkmanager"
          ++ lib.optional config.hardware.sane.enable "scanner"
          ++ lib.optionals config.services.printing.enable [ "lp" ];
          initialHashedPassword = "$6$aR9jNPxaGC31V1HC$Z9YLCQV9NwKNMTlBoonLg5YkwGp4/wjlSHYIx02vagvHLjBRN3unCmvQoqFMUXdy1PQt/JKm0PoL9VRUz2C/b1";
        };

        # Activate backups
        backupUsers = [ "jlk" ];
      };
  };
}
