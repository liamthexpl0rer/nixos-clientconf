{
  flake.modules.homeManager.hyprland = {
    services.hyprpaper = {
      enable = true;
      settings = {
        wallpaper = [
          {
            monitor = "";
            path = "~/Bilder/wallpapers/elitedangerous_sun-behind-planet.png";
          }
        ];
      };
    };
  };
}