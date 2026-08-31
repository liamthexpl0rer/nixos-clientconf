{
  flake.modules.nixos.hyprland = { pkgs, ... }: {
    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-termfilechooser ];
      config.common = {
        "org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
      };
    };
  };

  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings.window_rule = [
      {
        match.class = "yazi";
        float = true;
      }
    ];

    xdg.portal = {
      configFile."xdg-desktop-portal-termfilechooser/config" = {
        force = true;
        executable = true;
        text = ''
          [filechooser]
          cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
          default_dir=$HOME/Downloads
          create_help_file=1
          env=TERMCMD='kitty --class yazi --title filechooser'
          env=PATH="$PATH:/run/current-system/sw/bin"
          open_mode=suggested
          save_mode=last
        '';
      };
    };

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
