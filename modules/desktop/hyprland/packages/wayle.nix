{
  flake.modules.homeManager.hyprland = {
    services.wayle = {
      enable = true;

      settings = {
        # Configure modules
        modules = {
          clock = {
            format = "%d.%m.%y  %H:%M:%S";
            icon-show = false;
          };
          media = {
            format = "{{ artist }}";
            icon-type = "default";
          };
          window-title.format = "{{ app }}";

          volume.label-show = false;
          battery.label-show = false;
          network.label-show = false;
          bluetooth.label-show = false;
          notification.label-show = false;
        };

        # Configure style
        styling.palette = {
          bg = "#16161e";
          blue = "#7dcfff";
          elevated = "#202230";
          fg = "#c0caf5";
          fg-muted = "#a9b1d6";
          green = "#9ece6a";
          primary = "#7aa2f7";
          red = "#f7768e";
          surface = "#1a1b26";
          yellow = "#e0af68";
        };

        # Configure bar
        bar = {
          layout = [{
            monitor = "*";
            left = [
              "dashboard"
              "hyprland-workspaces"
              "window-title"
            ];
            center = [
              "clock"
            ];
            right = [
              "systray"
              "cava"
              "media"
              "volume"
              "network"
              "bluetooth"
              "battery"
              "notifications"
            ];
          }];
          location = "top";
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