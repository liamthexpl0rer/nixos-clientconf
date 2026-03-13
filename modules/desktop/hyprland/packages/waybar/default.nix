{
  flake.modules.homeManager.hyprland = {
    programs.waybar = {
      enable = true;
      systemd.enable = true;
    };
  };
}