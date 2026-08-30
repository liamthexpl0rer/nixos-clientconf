{ inputs, ... }: {
  flake.modules.homeManager.plasma = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    programs.plasma.panels = [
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
                dateDisplayFormat = "BesideTime";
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
  };
}
