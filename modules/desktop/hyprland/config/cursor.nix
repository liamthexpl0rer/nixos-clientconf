{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings.env = [
      {
        _args = [
          "HYPRCURSOR_THEME"
          "macOS"
        ];
      }
      {
        _args = [
          "HYPRCURSOR_SIZE"
          "24"
        ];
      }
    ];

    home.pointerCursor = {
      enable = true;
      hyprcursor.enable = true;

      package = pkgs.apple-cursor;
      name = "macOS";
      size = 24;
    };
  };
}
