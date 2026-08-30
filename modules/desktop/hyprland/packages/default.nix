{
  flake.modules.homeManager.hyprland = {
    programs.kitty.enable = true;
    services.hyprpolkitagent.enable = true;
  };
}
