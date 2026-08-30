{
  flake = {
    meta.users.jlk = {
      git = {
        email = "liamthexpl0rer@l14mx.de";
        username = "liamthexpl0rer";
        signingkey = "76337F2CA1CB537D";
      };
    };

    modules.nixos.jlk = { pkgs, ... }: {
      users.users.jlk = {
        isNormalUser = true;
        description = "L14m";
        extraGroups = [
          "networkmanager"
          "wheel"
          "scanner"
          "lp"
        ];
        initialPassword = "initpw";
      };
    };
  };
}
