{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings = {
      exec-once = [ "clipse -listen" ];
      windowrule = [ "float true, match:class clipse" ];
    };

    home.packages =  [ pkgs.wl-clipboard ];
    services.clipse = {
      enable = true;
    };
  };
}