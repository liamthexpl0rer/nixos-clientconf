{
  flake.modules.nixos.hyprland = {
    programs.neovim = {
      enable = true;
      defaultEditor = true;

      # Symlink aliases
      viAlias = true;
      vimAlias = true;

      # Set default behavior
      withRuby = false;
      withPython3 = false;
    };
  };
}
