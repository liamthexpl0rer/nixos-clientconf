{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    qt = {
      enable = true;
      style.name = "kvantum";
      platformTheme.name = "qtct";

      kvantum = {
        enable = true;
        themes = [ pkgs.catppuccin-kvantum ];

        settings.General.theme = "catppuccin-macchiato-green";
      };
    };
  };
}
