{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings = {
      windowrule = [ "float on, match:class yazi" ];
    };

    programs.yazi = {
      enable = true;
      plugins = with pkgs; {
        mount = yaziPlugins.mount;
        git = yaziPlugins.git;
      };
      keymap = {
        mgr.prepend_keymap = [
          { run = "plugin mount"; on = [ "M" ]; }
        ];
      };
    };
  };
}