{
  flake.modules.nixos.jlk = { pkgs, ... }: {
    users.users.jlk = {
      isNormalUser = true;
      description = "JLK";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [
        # Essential
        kdePackages.kate
        gnome.gvfs
        brave

        # Terminal
        fastfetch

        # Office
        protonmail-bridge-gui

        # Social
        stoat-desktop

        # Development/Coding
        nodejs_25
        jetbrains.webstorm

        # Other
        openrgb-with-all-plugins

        # Disabled due to errors in the build process (2026-02-05)
        #opencbm
        #vice
      ];
    };
  };
}
