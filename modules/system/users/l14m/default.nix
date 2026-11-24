{
  flake = {
    meta.users.l14m = {
      git = {
        email = "liamthexpl0rer@l14mx.de";
        username = "liamthexpl0rer";
        signingkey = "6DF02F41092A9B30";
      };
    };

    modules.nixos.l14m = {
      # Create user
      users.users.l14m = {
        isNormalUser = true;
        description = "L14m";
        extraGroups = [
          "wheel"
          "networkmanager"
          "scanner"
          "lp"
        ];
        initialHashedPassword = "$6$aR9jNPxaGC31V1HC$Z9YLCQV9NwKNMTlBoonLg5YkwGp4/wjlSHYIx02vagvHLjBRN3unCmvQoqFMUXdy1PQt/JKm0PoL9VRUz2C/b1";
      };

      # Activate backups
      backupUsers = [ "l14m" ];
    };
  };
}
