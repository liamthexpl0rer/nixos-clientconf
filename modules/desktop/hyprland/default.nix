{
  flake.modules.homeManager.hyprland = {
    programs.kitty.enable = true;
    programs.rofi.enable = true;

    wayland.windowManager.hyprland = {
      systemd = {
        enable = false;
        variables = [ "--all" ];
      };
      package = null;
      portalPackage = null;
      xwayland.enable = true;

      settings = {
        "$mod" = "SUPER";

        bind = [
          "$mod, Super_L, exec, pkill rofi || rofi -show drun"
        ];

       input = {
         kb_layout = "de";
         kb_variant = "nodeadkeys";
       };
      };
    };
  };
}