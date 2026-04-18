{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    # For working XEmbed tray icons
    home.packages = [ pkgs.kdePackages.plasma-workspace ];
    wayland.windowManager.hyprland.settings = {
      exec-once = [ "xembedsniproxy" ];
      windowrule = [ "match:xwayland true, match:title ^$, match:class ^$, match:initial_class ^$, match:initial_title ^$, opacity 0.0, float true, no_blur on" ];
    };

    programs.waybar = {
      enable = true;
      systemd.enable = true;
    };
  };
}