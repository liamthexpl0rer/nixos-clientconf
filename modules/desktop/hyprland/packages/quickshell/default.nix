{
  flake.modules.homeManager.hyprland = { config, pkgs, ... }: {
    home.packages = [ pkgs.brightnessctl ];

    programs.quickshell = {
      enable = true;
      systemd.enable = true;
    };

    home.file = {
      ".config/quickshell" = {
        source = config.lib.file.mkOutOfStoreSymlink ./_dotfiles;
      };
    };
  };
}