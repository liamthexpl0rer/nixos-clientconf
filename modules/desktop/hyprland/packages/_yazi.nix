{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings.window_rule = [
      {
        match.class = "yazi";
        float = true;
      }
    ];

    programs.yazi = {
      enable = true;
      plugins = with pkgs; {
        mount = yaziPlugins.mount;
        git = yaziPlugins.git;
      };
      keymap = {
        mgr.prepend_keymap = [
          {
            run = "plugin mount";
            on = [ "M" ];
          }
        ];
      };
    };
  };
}
