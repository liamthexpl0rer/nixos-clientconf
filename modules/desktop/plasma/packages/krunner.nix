{ inputs, ... }: {
  flake.modules.homeManager.plasma = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    programs.plasma.krunner = {
      position = "center";
      historyBehavior = "enableSuggestions";
      shortcuts = {
        launch = [
          "Alt+F2"
          "Meta"
          "Alt+Space"
          "Search"
        ];
      };
    };
  };
}
