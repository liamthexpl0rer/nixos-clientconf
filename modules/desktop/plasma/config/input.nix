{ inputs, ... }: {
  flake.modules.homeManager.plasma = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    programs.plasma.input = {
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
  };
}
