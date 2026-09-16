{
  flake = {
    meta.users.l14m = {
      git = {
        email = "liamthexpl0rer@l14mx.de";
        username = "liamthexpl0rer";
        signingkey = "76337F2CA1CB537D";
      };
    };

    modules.nixos.l14m =
      {
        pkgs,
        hostConfig,
        config,
        ...
      }:
      {
        # Create user
        users.users.l14m = {
          isNormalUser = true;
          description = "L14m";
          extraGroups = [
            "networkmanager"
            "wheel"
            "scanner"
            "lp"
          ];
          initialHashedPassword = "$6$aR9jNPxaGC31V1HC$Z9YLCQV9NwKNMTlBoonLg5YkwGp4/wjlSHYIx02vagvHLjBRN3unCmvQoqFMUXdy1PQt/JKm0PoL9VRUz2C/b1";
        };
      };
  };
}
