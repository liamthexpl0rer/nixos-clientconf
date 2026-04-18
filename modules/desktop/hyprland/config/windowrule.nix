{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland.settings.windowrule = [
      "float on, match:class xdg-desktop-portal-gtk"
    ];
  };
}