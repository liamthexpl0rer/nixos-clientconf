{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland.settings.window_rule = [
      {
        # Let the XDG desktop portal float
        match.class = "xdg-desktop-portal-gtk";
        float = true;
      }
    ];
  };
}
