{
  flake.modules.homeManager.hyprland = {
    services.hyprpaper = {
      enable = true;
      settings = {
        wallpaper = [
          {
            monitor = "";
            path = "~/Pictures/wallpapers/elitedangerous_sun-behind-planet.png";
          }
        ];
      };
    };
  };
}
