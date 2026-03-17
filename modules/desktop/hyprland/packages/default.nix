{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    programs.kitty.enable = true;
    services.hyprpolkitagent.enable = true;
  };
}