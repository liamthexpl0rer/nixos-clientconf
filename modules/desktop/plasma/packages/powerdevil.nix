{ inputs, ... }: {
  flake.modules.homeManager.plasma = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    programs.plasma.powerdevil = {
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
  };
}
