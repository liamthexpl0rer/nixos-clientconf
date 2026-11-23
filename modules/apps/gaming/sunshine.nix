{
  flake.modules.nixos.sunshine = { pkgs, cfg, inputs, ... }: {
    home-manager.users.${cfg.user}.imports = [
      inputs.flake.modules.homeManager.sunshine
    ];

    services.sunshine = {
      enable = true;
      openFirewall = true;
      capSysAdmin = true;
      settings = {
        output_name = "SUNSHINE-1";
        global_prep_cmd = builtins.toJSON [
          {
            do = "sunshine-headless start";
            undo = "sunshine-headless stop";
          }
        ];
      };

      applications.apps = [
        {
          name = "Steam Big Picture";
          image = "steam.png";
          output = "/tmp/sunshine-sbp.log";
          cmd = "sunshine-steam-bpm";
          prep-cmd = [{
            do = "";
            undo = "setsid flatpak run com.valvesoftware.Steam steam://close/bigpicture";
          }];
          image-path = "steam.png";
        }
      ];
    };

    environment.systemPackages = [
      (pkgs.writeShellScriptBin "sunshine-headless" ''
        set -euo pipefail

        # Select the current hyprland instance
        instance_sig="$(ls -t "/run/user/1000/hypr" | head -n1)"
        if [ -z "$instance_sig" ]; then
          echo "sunshine-headless: No hyprland instance in /run/user/1000/hypr found!" >&2
          exit 1
        fi

        export XDG_RUNTIME_DIR="/run/user/1000"
        export HYPRLAND_INSTANCE_SIGNATURE="$instance_sig"

        case "''${1:-}" in
          start)
            exec hyprctl eval "sunshine($SUNSHINE_CLIENT_WIDTH,$SUNSHINE_CLIENT_HEIGHT,$SUNSHINE_CLIENT_FPS,$SUNSHINE_CLIENT_HDR)"
            ;;
          stop)
            exec hyprctl eval "sunshine()"
            ;;
          *)
            echo "usage: sunshine-headless start|stop" >&2
            exit 1
            ;;
        esac
      '')
      (pkgs.writeShellScriptBin "sunshine-steam-bpm" ''
        instance_sig="$(ls -t "/run/user/1000/hypr" | head -n1)"
        export XDG_RUNTIME_DIR="/run/user/1000"
        export HYPRLAND_INSTANCE_SIGNATURE="$instance_sig"

        bpm_open() { hyprctl clients | grep -q 'title: Steam Big Picture Mode'; }

        # Start Steam BPM
        flatpak run com.valvesoftware.Steam steam://open/bigpicture &

        # Wait for Steam BPM
        for _ in $(seq 1 60); do
          bpm_open && break
          sleep 1
        done

        # Solange BPM geöffnet ist, die Sitzung offenhalten.
        while bpm_open; do
          sleep 2
        done
      '')
    ];
  };

  # Setup headless display/monitor for sunshine in hyprland
  flake.modules.homeManager.sunshine = {
    wayland.windowManager.hyprland = {
      extraConfig = ''
        require('sunshine')

        hl.workspace_rule {
          workspace = '11',
          monitor = 'SUNSHINE-1',
          default = true,
          persistent = true,
        }

        hl.window_rule {
          match = { 
            class = 'steam',
            title = 'Steam Big Picture Mode',
          },
          workspace = '11',
          fullscreen = true,
        }

        hl.on("window.close", function(w)
          if w and w.class and w.class:match('^steam_app_.*') then
            hl.dispatch(hl.dsp.window.fullscreen({ window = "title:Steam Big Picture Mode", action = "set" }))
          end
        end)

        hl.on("hyprland.start", function()
          hl.exec_cmd("hyprctl output create headless SUNSHINE-1")
        end)
      '';
      settings.monitor = [{
        output = "SUNSHINE-1";
        disabled = true;
      }];
    };

    xdg.configFile."hypr/sunshine.lua".text = ''
      function sunshine(width, height, fps, hdr)
        if not width then
          -- Runs when stopping stream
          hl.monitor{ output = 'SUNSHINE-1', disabled = true }
        else
          -- Runs when starting stream
          hl.monitor{
            output = 'SUNSHINE-1',
            disabled = false,
            mode = string.format('%dx%d@%d', width, height, fps),
            -- These are just examples/what I use, set to what you wanna
            position = 'auto-left',
            scale = width == 3840 and 2 or 1,
            bitdepth = hdr and 10 or 8,
            -- HDR probably doesn't work, but maybe one day
            supports_hdr = hdr and 1 or -1,
            supports_wide_color = hdr and 1 or -1,
            cm = hdr and 'hdr' or 'auto',
          }
        end
      end
    '';
  };
}