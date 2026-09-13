{
  flake.modules.homeManager.hyprland = {
    programs.neovim = {
      enable = true;
      defaultEditor = true;

      # Set default behavior
      withRuby = false;
      withPython3 = false;
    };
  };
}