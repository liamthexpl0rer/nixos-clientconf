{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings = {
      env = [
        "HYPRCURSOR_THEME,macOS"
        "HYPRCURSOR_SIZE,24"
      ];
    };

    home.pointerCursor = {
      hyprcursor.enable = true;

      package = pkgs.apple-cursor;
      name = "macOS";
      size = 24;
    };
  };
}