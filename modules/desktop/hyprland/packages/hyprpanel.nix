{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    programs.hyprpanel = {
      enable = true;

      settings = {
        # Configure bar layouts for monitors.
        bar.bluetooth.label = false;
        bar.network.label = false;
        bar.media = {
          format = "{artist}";
          show_active_only = true;
        };
        bar.clock = {
          showIcon = false;
          format = "%d.%m.%y  %H:%M:%S";
        };

        bar.layouts = {
          "*" = {
            left = [
              "dashboard"
              "workspaces"
              "windowtitle"
            ];
            middle = [
              "clock"
            ];
            right = [
              "systray"
              "media"
              "volume"
              "network"
              "bluetooth"
              "battery"
              "notifications"
            ];
          };
        };

        # Configure dashboard menu
        menus.dashboard = {
          controls.enabled = false;
          directories.enabled = false;
          powermenu = {
            logout = "hyprshutdown -t 'Logging out...' --post-cmd 'hyprctl dispatch exit'";
            reboot = "hyprshutdown -t 'Restarting...' --post-cmd 'reboot'";
            shutdown = "hyprshutdown -t 'Shutting down...' --post-cmd 'shutdown -P 0'";
          };
        };
      };
    };
  };
}