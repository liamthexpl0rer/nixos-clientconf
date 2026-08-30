{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland = {
      configType = "lua";
      settings = {
        monitor = [
          {
            output = "";
            mode = "highrr";
            position = "auto";
            scale = 1;
          }
          {
            output = "HDMI-A-1";
            mode = "preferred";
            position = "auto";
            scale = 1;
          }
        ];
      };
    };
  };
}
