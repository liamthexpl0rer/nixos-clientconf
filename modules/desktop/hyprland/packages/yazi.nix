{
  flake.modules.nixos.hyprland = { pkgs, ... }: {
    # Configure dependencies
    services.udisks2.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-termfilechooser ];
      config.common = {
        "org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
      };
    };
  };

  flake.modules.homeManager.hyprland = { lib, pkgs, ... }: {
    wayland.windowManager.hyprland.settings =
      let
        b = key: dispatcher: {
          _args = [
            key
            (lib.generators.mkLuaInline dispatcher)
          ];
        };
        bo = key: dispatcher: opts: {
          _args = [
            key
            (lib.generators.mkLuaInline dispatcher)
            (lib.generators.mkLuaInline opts)
          ];
        };
      in
      {
        window_rule = [
          {
            match.class = "yazi";
            float = true;
          }
        ];
        bind = [
          (b "SUPER + E" "hl.dsp.exec_cmd(\"kitty --class yazi -e 'yazi'\")")
        ];
      };

    xdg.configFile."xdg-desktop-portal-termfilechooser/config" = {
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

    # Install and configure yazi
    programs.yazi = {
      enable = true;
      enableZshIntegration = true;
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
