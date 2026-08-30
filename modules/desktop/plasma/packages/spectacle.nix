{ inputs, ... }: {
  flake.modules.homeManager.plasma = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    programs.plasma.spectacle = {
      shortcuts = {
        launch = "Meta+Shift+S";
        captureActiveWindow = "Meta+Print";
        captureCurrentMonitor = "Print";
      };
    };
  };
}
