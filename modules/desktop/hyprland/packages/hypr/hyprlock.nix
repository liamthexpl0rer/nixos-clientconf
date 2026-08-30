{
  flake.modules.homeManager.hyprland = {
    programs.hyprlock = {
      enable = true;
      settings = {
        general = {
          ignore_empty_input = true;
          fail_timeout = 1000;
        };

        animations = {
          enabled = true;
          fade_in = {
            duration = 300;
            bezier = "easeOutQuint";
          };
          fade_out = {
            duration = 300;
            bezier = "easeOutQuint";
          };
        };

        background = [
          {
            path = "~/Pictures/wallpapers/beautiful_dark_city.jpg";
            blur_passes = 3;
            blur_size = 8;
          }
        ];

        input-field = [
          {
            monitor = "";
            size = "300, 60";
            outline_thickness = 4;
            dots_size = 0.2;
            dots_spacing = 0.2;
            dots_center = true;
            outer_color = "rgb(24, 25, 38)";
            inner_color = "rgb(91, 96, 120)";
            font_color = "rgb(202, 211, 245)";
            fade_on_empty = false;
            placeholder_text = "󰌾 Logged in as $USER";
            hide_input = false;
            check_color = "rgb(24, 25, 38)";
            fail_color = "rgb(248, 81, 73)";
            fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
            capslock_color = "rgb(227, 179, 65)";
            position = "0, -30";
            halign = "center";
            valign = "center";
          }
        ];

        label = [
          # Show time
          {
            text = "$TIME";
            color = "rgb(230, 237, 243)";
            font_size = 90;
            font_family = "JetBrainsMono Nerd Font";
            position = "0, 200";
            halign = "center";
            valign = "center";
          }
          # Show date
          {
            monitor = "";
            text = "cmd[update:43200000] date +'%A, %d %B %Y'";
            color = "rgb(230, 237, 243)";
            font_size = 25;
            font_family = "JetBrainsMono Nerd Font";
            position = "0, 110";
            halign = "center";
            valign = "center";
          }
        ];
      };
    };
  };
}
