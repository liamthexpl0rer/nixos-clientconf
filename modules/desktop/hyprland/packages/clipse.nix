{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland.settings = {
      exec-once = [ "clipse -listen" ];
      windowrule = [ "float true, match:class clipse" ];
    };

    services.clipse = {
      enable = true;
    };
  };
}