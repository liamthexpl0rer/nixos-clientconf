{
  flake.modules.homeManager.hyprland = { pkgs, lib, ... }: {
    home.packages = [ pkgs.playerctl ];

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
          # Main binds
          (b "SUPER + Super_L" "hl.dsp.exec_cmd(\"hyprlauncher\")")
          (b "SUPER + C" "hl.dsp.window.close()")
          (b "SUPER + F" "hl.dsp.window.fullscreen()")
          (b "SUPER + E" "hl.dsp.exec_cmd(\"kitty --class yazi -e 'yazi'\")")
          (b "SUPER + V" "hl.dsp.exec_cmd(\"cursor-clip\")")

          # Screenshots
          (b "SUPER + Shift_L" "hl.dsp.exec_cmd(\"grimblast copysave area\")")
          (b "SUPER + Print" "hl.dsp.exec_cmd(\"grimblast copysave screen\")")
          (b "Print" "hl.dsp.exec_cmd(\"grimblast copysave active\")")

          # Power and lock options
          (b "SUPER + L" "hl.dsp.exec_cmd(\"hyprlock\")")
          (b "SUPER + M" "hl.dsp.exec_cmd(\"command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown -t 'Shutting down...' --post-cmd 'shutdown -P 0' || uwsm stop\")")

          # Move window focus
          (b "SUPER + left" "hl.dsp.focus({ direction = \"left\" })")
          (b "SUPER + right" "hl.dsp.focus({ direction = \"right\" })")
          (b "SUPER + up" "hl.dsp.focus({ direction = \"up\" })")
          (b "SUPER + down" "hl.dsp.focus({ direction = \"down\" })")

          # Scroll through existing workspaces
          (b "SUPER + mouse_down" "hl.dsp.focus({ workspace = \"e+1\" })")
          (b "SUPER + mouse_up" "hl.dsp.focus({ workspace = \"e-1\" })")

          # Switch workspaces
          (b "SUPER + 1" "hl.dsp.focus({ workspace = \"1\"})")
          (b "SUPER + 2" "hl.dsp.focus({ workspace = \"2\"})")
          (b "SUPER + 3" "hl.dsp.focus({ workspace = \"3\"})")
          (b "SUPER + 4" "hl.dsp.focus({ workspace = \"4\"})")
          (b "SUPER + 5" "hl.dsp.focus({ workspace = \"5\"})")
          (b "SUPER + 6" "hl.dsp.focus({ workspace = \"6\"})")
          (b "SUPER + 7" "hl.dsp.focus({ workspace = \"7\"})")
          (b "SUPER + 8" "hl.dsp.focus({ workspace = \"8\"})")
          (b "SUPER + 9" "hl.dsp.focus({ workspace = \"9\"})")

          # Move/resize windows
          (bo "SUPER + mouse:272" "hl.dsp.window.drag()" "{ mouse = true }")
          (bo "SUPER + mouse:273" "hl.dsp.window.resize()" "{ mouse = true }")

          # Multimedia keys
          (bo "XF86AudioRaiseVolume" "hl.dsp.exec_cmd(\"wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+\")"
            "{ locked = true, repeating = true }"
          )
          (bo "XF86AudioLowerVolume" "hl.dsp.exec_cmd(\"wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-\")"
            "{ locked = true, repeating = true }"
          )
          (bo "XF86AudioMute" "hl.dsp.exec_cmd(\"wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle\")"
            "{ locked = true, repeating = true }"
          )
          (bo "XF86AudioMicMute" "hl.dsp.exec_cmd(\"wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle\")"
            "{ locked = true, repeating = true }"
          )
          (bo "XF86MonBrightnessUp" "hl.dsp.exec_cmd(\"brightnessctl -e4 -n2 set 5%+\")"
            "{ locked = true, repeating = true }"
          )
          (bo "XF86MonBrightnessDown" "hl.dsp.exec_cmd(\"brightnessctl -e4 -n2 set 5%-\")"
            "{ locked = true, repeating = true }"
          )

          # Requires playerctl
          (bo "XF86AudioNext" "hl.dsp.exec_cmd(\"playerctl next\")" "{ locked = true }")
          (bo "XF86AudioPause" "hl.dsp.exec_cmd(\"playerctl play-pause\")" "{ locked = true }")
          (bo "XF86AudioPlay" "hl.dsp.exec_cmd(\"playerctl play-pause\")" "{ locked = true }")
          (bo "XF86AudioPrev" "hl.dsp.exec_cmd(\"playerctl previous\")" "{ locked = true }")
        ];
      };
  };
}
