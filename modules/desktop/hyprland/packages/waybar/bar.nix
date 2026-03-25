{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    home.packages = with pkgs; [
      pavucontrol
    ];

    programs.waybar.settings = {
      mainBar = {
        position = "top";
        layer = "top";
        height = 48;
        tooltip = false;
        modules-left = [
          "hyprland/workspaces"
        ];
        modules-center = [
          "custom/date"
        ];
        modules-right = [
          "tray"
          "custom/notifications"
          "pulseaudio"
          "network"
          "bluetooth"
          "battery"
          "battery#charging"
          "custom/power"
        ];
        "custom/notifications" = {
          exec = "~/.config/waybar/scripts/notifications";
          return-type = "json";
          interval = 5;
          signal = 1;
          on-click = "qs ipc call notifications toggle";
          tooltip = false;
        };
        "custom/date" = {
          format = {};
          exec = "date +'%X %x'";
          interval = 1;
          tooltip = false;
        };
        "hyprland/workspaces" = {
          sort-by = "name";
          tooltip = false;
        };
        tray = {
          icon-size = 18;
          spacing = 12;
        };
        network = {
          format-icons = [
            "󰤟"
            "󰤢"
            "󰤥"
            "󰤨"
          ];
          format-wifi = "{icon}";
          format-ethernet = "󰈀";
          format-linked = "󰄡";
          format-disconnected = "󰌙";
          on-click = "qs ipc call controlcenter toggle";
          tooltip = false;
        };
        bluetooth = {
          format = "󰂯";
          format-disabled = "󰂲";
          format-connected = "󰂱 {num_connections}";
          on-click = "qs ipc call controlcenter toggle";
          tooltip = false;
        };
        battery = {
          full-at = 95;
          states = {
            warning = 30;
            critical = 10;
          };
          format = "{icon}";
          format-plugged = "";
          format-charging = "";
          format-icons = [
            "󰂎"
            "󰁺"
            "󰁻"
            "󰁼"
            "󰁽"
            "󰁾"
            "󰁿"
            "󰂀"
            "󰂁"
            "󰂂"
            "󰁹"
          ];
          on-click = "qs ipc call controlcenter toggle";
          tooltip = false;
        };
        "battery#charging" = {
          full-at = 95;
          states = {
            warning = 30;
            critical = 10;
          };
          format = "";
          format-plugged = "󰂄";
          format-charging = "{icon}";
          format-icons = [
            "󰢟"
            "󰢜"
            "󰂆"
            "󰂇"
            "󰂈"
            "󰢝"
            "󰂉"
            "󰢞"
            "󰂊"
            "󰂋"
            "󰂅"
          ];
          on-click = "qs ipc call controlcenter toggle";
          tooltip = false;
        };
        "custom/power" = {
           format = {};
           exec = "ls /sys/class/power_supply/BAT* >/dev/null 2>&1 && echo '' || echo '󰁹'";
           interval = "once";
           tooltip = false;
        };
        pulseaudio = {
          format = "{icon}";
          format-muted = "󰝟";
          on-click = "qs ipc call controlcenter toggle";
          on-click-right = "pavucontrol";
          on-scroll-up = "wpctl set-volume -l 1.3 @DEFAULT_SINK@ 5%+";
          on-scroll-down = "wpctl set-volume @DEFAULT_SINK@ 5%-";
          scroll-step = 5;
          format-icons = {
            headphone = "󱡏";
            hands-free = "󱡏";
            headset = "󰋎";
            default = [ "" ];
          };
          tooltip = false;
        };
      };
    };
  };
}