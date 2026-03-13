{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland.settings = {
      windowrule = [ "float on, match:class yazi" ];
    };
    programs.yazi.enable = true;
  };
}