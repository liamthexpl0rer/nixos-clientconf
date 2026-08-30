{
  flake.modules.homeManager.hyprland = { lib, ... }: {
    wayland.windowManager.hyprland.settings.workspace_rule = [
      {
        workspace = "f[-1]";
        gaps_out = 2;
        gaps_in = 2;
      }
    ];
  };
}
