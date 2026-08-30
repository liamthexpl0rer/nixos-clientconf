{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings.window_rule = [
      {
        match.class = "org.gnome.Nautilus";
        float = true;
      }
    ];
    home.packages = [ pkgs.nautilus ];
  };
}
