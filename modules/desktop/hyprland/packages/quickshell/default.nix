{
  flake.modules.homeManager.hyprland = { config, ... }: {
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