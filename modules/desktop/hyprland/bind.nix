{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland.settings.bind = [
      "$mod, Super_L, exec, pkill rofi || rofi -show drun"
    ];
  };
}