{
  flake.modules.homeManager.hyprland = {
    programs.kitty.enable = true;
    programs.rofi.enable = true;

    wayland.windowManager.hyprland = {
      enable = true;
      # systemd = {
      #   enable = false;
      #   variables = [ "--all" ];
      # };
      package = null;
      portalPackage = null;

      settings = {
        "$mod" = "SUPER";
      };
    };
  };
}