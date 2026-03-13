{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    home.packages = with pkgs; [
      networkmanagerapplet
    ];

    wayland.windowManager.hyprland.settings = {
      exec-once = [ "nm-applet --indicator" ];
    };
  };
}