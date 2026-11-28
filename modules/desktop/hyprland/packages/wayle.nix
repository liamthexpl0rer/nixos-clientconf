{
  flake.modules.nixos.hyprland = {
    services.upower.enable = true;
    services.power-profiles-daemon.enable = true;
  };

  flake.modules.homeManager.hyprland = {
    services.wayle = {
      enable = true;

      settings = {
        # Disable wallpaper engine
        wallpaper.engine-enabled = false;

        # Configure style
        styling.palette = {
          bg = "#16161e";
          fg = "#ffffff";
          primary = "#ffffff";
          surface = "#1a1b26";
        };

        # Configure modules
        modules = {
          clock = {
            label-color = "#ffffff";
            format = "%d.%m.%y  %H:%M:%S";
            icon-show = false;
          };
          media = {
            format = "{{ artist }}";
            icon-color = "#ffffff";
            label-color = "#ffffff";
            icon-type = "spinning-disc";
          };
          volume = {
            label-show = false;
            icon-color = "#ffffff";
          };
          network = {
            label-show = false;
            icon-color = "#ffffff";
          };
          bluetooth = {
            icon-color = "#ffffff";
            label-show = false;
          };
          battery = {
            icon-color = "#ffffff";
            label-show = false;
          };
          window-title = {
            format = "{{ app }}";
            icon-color = "#ffffff";
            label-color = "#ffffff";
          };
          hyprland-workspaces = {
            monitor-specific = false;
            active-indicator = "underline";
            active-color = "#ffffff";
          };
          dashboard = {
            icon-color = "#ffffff";
            dropdown-lock-command = "hyprlock";
            dropdown-logout-command = "hyprshutdown -t 'Logging out...' --post-cmd 'hyprctl dispatch exit'";
            dropdown-reboot-command = "hyprshutdown -t 'Restarting...' --post-cmd 'reboot'";
            dropdown-poweroff-command = "hyprshutdown -t 'Shutting down...' --post-cmd 'shutdown -P 0'";
          };
          notification = {
            label-show = false;
            icon-color = "#ffffff";
            blocklist = [
              "steam_app_*"
              "stoat-desktop"
              "dev.vencord.Vesktop"
            ];
          };
        };

        # Configure bar
        bar = {
          scale = 0.90;
          padding = 0;
          module-gap = 0;
          button-variant = "basic";
          button-bg-opacity = 0;
          background-opacity = 0;
          location = "top";

          # Configure Layout
          layout = [
            {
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
                "media"
                "volume"
                "network"
                "bluetooth"
                "battery"
                "notifications"
              ];
            }
          ];
        };
      };
    };
  };
}
