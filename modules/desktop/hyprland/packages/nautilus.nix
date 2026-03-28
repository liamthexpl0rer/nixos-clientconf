{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings = {
      windowrule = [ "float on, match:class org.gnome.Nautilus" ];
    };
    home.packages = [ pkgs.nautilus ];
  };
}