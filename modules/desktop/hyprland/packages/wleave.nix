{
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
        bind = [
          (b "SUPER + M" "hl.dsp.exec_cmd(\"wleave\")")
        ];
      };

    programs.wleave = {
      enable = true;
      settings = {
        buttons = [
          {
            label = "lock";
            text = "Lock";
            action = "hyprlock";
            keybind = "l";
            icon = "${pkgs.wleave}/share/wleave/icons/lock.svg";
          }
          {
            label = "logout";
            text = "Logout";
            action = "hyprshutdown -t 'Logging out...' --post-cmd 'hyprctl dispatch exit'";
            keybind = "e";
            icon = "${pkgs.wleave}/share/wleave/icons/logout.svg";
          }
          {
            label = "shutdown";
            text = "Shutdown";
            action = "hyprshutdown -t 'Shutting down...' --post-cmd 'shutdown -P 0' || uwsm stop";
            keybind = "s";
            icon = "${pkgs.wleave}/share/wleave/icons/shutdown.svg";
          }
          {
            label = "suspend";
            text = "Suspend";
            action = "systemctl suspend";
            keybind = "u";
            icon = "${pkgs.wleave}/share/wleave/icons/suspend.svg";
          }
          {
            label = "reboot";
            text = "Reboot";
            action = "hyprshutdown -t 'Restarting...' --post-cmd 'reboot' || uwsm stop";
            keybind = "r";
            icon = "${pkgs.wleave}/share/wleave/icons/reboot.svg";
          }
        ];
      };
    };
  };
}
