{
  flake = {
    meta.users.jlk = {
      git = {
        email = "liamthexpl0rer@noreply.codeberg.org";
        username = "liamthexpl0rer";
        signingkey = "76337F2CA1CB537D";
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
