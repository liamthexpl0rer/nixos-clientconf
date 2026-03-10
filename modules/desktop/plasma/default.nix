{ inputs, ... }: {

  flake.modules.homeManager.desktop = { pkgs, kdePackages, ... }: {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    home.packages = with pkgs; [
      tela-icon-theme
      colorfuldarkglobal6-kde
      local.styleglobal6-kde
    ];

    programs.plasma = {
      enable = true;
      overrideConfig = true;

      workspace = {
        theme = "Amethyst";
        iconTheme = "Tela-dark";
        colorScheme = "StyleDarkCyanColor";
        windowDecorations = {
          library = "org.kde.kwin.aurorae.v2";
          theme = "__aurorae__svg__Colorful-Dark-Color-Aurorae-6";
        };
        cursor.theme = "WhiteSur-cursors";
      };

      desktop = {
        icons = {
          arrangement = "leftToRight";
          alignment = "left";
        };
      };

      panels = [
        {
          alignment = "center";
          location = "bottom";
          floating = true;
          hiding = "dodgewindows";
          lengthMode = "fit";
          opacity = "translucent";
          screen = "all";
          height = 56;
          widgets = [
            {
              name = "org.kde.plasma.icontasks";
              config = {
                General = {
                  launchers = [
                    "applications:org.kde.konsole.desktop"
                    "applications:org.kde.dolphin.desktop"
                    "preferred://browser"
                    "applications:org.mozilla.Thunderbird.desktop"
                    "applications:dev.vencord.Vesktop.desktop"
                    "applications:com.valvesoftware.Steam.desktop"
                  ];
                };
              };
            }
          ];
        }
        {
          alignment = "center";
          location = "top";
          hiding = "none";
          lengthMode = "fill";
          opacity = "adaptive";
          screen = "all";
          height = 32;
          widgets = [
            {
              name = "org.kde.plasma.icontasks";
              config = {
                General = {
                  launchers = [
                    "showOnlyCurrentActivity=false"
                    "showOnlyCurrentDesktop=false"
                    "showOnlyCurrentScreen=true"
                  ];
                };
              };
            }
            {
              name = "org.kde.plasma.pager";
            }
            {
              name = "org.kde.plasma.panelspacer";
              config = {
                expanding = true;
              };
            }
            {
              name = "org.kde.plasma.digitalclock";
              config = {
                Appearance = {
                  use24hFormat = true;
                  dateDisplayFormat= "BesideTime";
                };
              };
            }
            {
              name = "org.kde.plasma.weather";
            }
            {
              name = "org.kde.plasma.panelspacer";
              config = {
                expanding = true;
              };
            }
            {
              name = "org.kde.plasma.marginsseparator";
            }
            {
              systemTray.items = {
                hidden = [
                  "org.kde.plasma.clipboard"
                ];
                shown = [
                  "org.kde.plasma.notifications"
                  "org.kde.plasma.cameraindicator"
                  "org.kde.plasma.bluetooth"
                  "org.kde.plasma.mediacontroller"
                  "org.kde.plasma.volume"
                  "org.kde.plasma.brightness"
                  "org.kde.plasma.battery"
                  "org.kde.plasma.networkmanagement"
                  "org.kde.plasma.printmanager"
                  "org.kde.kdeconnect"
                ];
              };
            }
          ];
        }
      ];

      krunner = {
        position = "center";
        historyBehavior = "enableSuggestions";
        shortcuts = {
          launch = ["Alt+F2" "Meta" "Alt+Space" "Search"];
        };
      };

      spectacle = {
        shortcuts = {
          launch = "Meta+Shift+S";
          captureActiveWindow = "Meta+Print";
          captureCurrentMonitor = "Print";
        };
      };

      input = {
        keyboard = {
          layouts = [
            {
              layout = "de";
            }
          ];
          repeatDelay = 600;
          repeatRate = 25;
        };
      };

      powerdevil = {
        general.pausePlayersOnSuspend = true;
        AC = {
          dimKeyboard.enable = true;
          displayBrightness = 100;
          keyboardBrightness = 50;
          inhibitLidActionWhenExternalMonitorConnected = true;
          powerProfile = "performance";
          autoSuspend = {
            idleTimeout = 1800;
          };
          turnOffDisplay = {
            idleTimeout = 600;
          };
        };
        battery = {
          dimKeyboard.enable = true;
          displayBrightness = 70;
          keyboardBrightness = 30;
          powerProfile = "balanced";
          dimDisplay = {
            enable = true;
            idleTimeout = 60;
          };
          turnOffDisplay = {
            idleTimeout = 120;
          };
          autoSuspend = {
            action = "sleep";
            idleTimeout = 140;
          };
        };

        batteryLevels = {
          lowLevel = 20;
          criticalLevel = 5;
        };
      };

      shortcuts = {
        kmix = {
          decrease_microphone_volume = "Microphone Volume Down";
          decrease_volume = "Volume Down";
          decrease_volume_small = "Shift+Volume Down";
          increase_microphone_volume = "Microphone Volume Up";
          increase_volume = "Volume Up";
          increase_volume_small = "Shift+Volume Up";
          mic_mute = ["Microphone Mute" "Meta+Volume Mute"];
          mute = "Volume Mute";
        };
        ksmserver = {
          "Lock Session" = ["Meta+L" "Screensaver"];
          "Log Out" = "Ctrl+Alt+Del";
        };
        kwin = {
          "Kill Window" = "Meta+Ctrl+Esc";
          "Switch to Desktop 1" = "Ctrl+F1";
          "Switch to Desktop 2" = "Ctrl+F2";
          "Switch to Desktop 3" = "Ctrl+F3";
          "Switch to Desktop 4" = "Ctrl+F4";
          "Walk Through Windows" = ["Meta+Tab" "Alt+Tab"];
          "Window Close" = "Alt+F4";
          "Window Operations Menu" = "Alt+F3";
          "Window Quick Tile Bottom" = "Meta+Down";
          "Window Quick Tile Left" = "Meta+Left";
          "Window Quick Tile Right" = "Meta+Right";
          "Window Quick Tile Top" = "Meta+Up";
          "Window to Next Screen" = "Meta+Shift+Right";
          "Window to Previous Screen" = "Meta+Shift+Left";
        };
        mediacontrol = {
          nextmedia = "Media Next";
          pausemedia = "Media Pause";
          playpausemedia = "Media Play";
          previousmedia = "Media Previous";
          seekbackwardmedia = "Media Rewind";
          seekforwardmedia = "Media Fast Forward";
          stopmedia = "Media Stop";
        };
        org_kde_powerdevil = {
          "Decrease Keyboard Brightness" = "Keyboard Brightness Down";
          "Decrease Screen Brightness" = "Monitor Brightness Down";
          "Decrease Screen Brightness Small" = "Shift+Monitor Brightness Down";
          "Increase Keyboard Brightness" = "Keyboard Brightness Up";
          "Increase Screen Brightness" = "Monitor Brightness Up";
          "Increase Screen Brightness Small" = "Shift+Monitor Brightness Up";
          Hibernate = "Hibernate";
          PowerDown = "Power Down";
          PowerOff = "Power Off";
          Sleep = "Sleep";
          "Toggle Keyboard Backlight" = "Keyboard Light On/Off";
        };
        plasmashell = {
          clipboard_action = "Meta+Ctrl+X";
          "Slideshow Wallpaper Next Image" = [ ];
          "activate application launcher" = "Alt+F1";
          "activate task manager entry 1" = "Meta+1";
          "activate task manager entry 2" = "Meta+2";
          "activate task manager entry 3" = "Meta+3";
          "activate task manager entry 4" = "Meta+4";
          "activate task manager entry 5" = "Meta+5";
          "activate task manager entry 6" = "Meta+6";
          "activate task manager entry 7" = "Meta+7";
          "activate task manager entry 8" = "Meta+8";
          "activate task manager entry 9" = "Meta+9";
          "activate task manager entry 10" = "Meta+0";
          "manage activities" = "Meta+Q";
          "next activity" = "Meta+A";
          "previous activity" = "Meta+Shift+A";
          "show dashboard" = "Ctrl+F12";
        };
      };
    };
  };
}
