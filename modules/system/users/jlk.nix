{
  flake = {
    meta.users.jlk = {
      git = {
        email = "liamthexpl0rer@pm.me";
        username = "liamthexpl0rer";
        signingkey = "CA0665A319E98B8B";
      };
    };


    modules.nixos.jlk = { pkgs, ... }: {
      users.users.jlk = {
        isNormalUser = true;
        description = "JLK";
        extraGroups = [ "networkmanager" "wheel" ];
        packages = with pkgs; [
          # Essential
          kdePackages.kate

          # Office
          protonmail-bridge-gui

          # Other
          openrgb-with-all-plugins

          # Disabled due to errors in the build process (2026-02-05)
          #opencbm
          #vice
        ];
        initialPassword = "initpw";
      };
    };
  };
}
