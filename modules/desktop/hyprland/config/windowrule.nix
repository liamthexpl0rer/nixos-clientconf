{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland.settings.windowrule = [
      "fullscreen on, match:class steam_app_(.*)"
      "float on, match:class xdg-desktop-portal-gtk"
    ];
  };
}