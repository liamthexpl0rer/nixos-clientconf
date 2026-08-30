{ inputs, ... }: {
  flake.modules.homeManager.plasma = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    programs.plasma.desktop = {
      icons = {
        arrangement = "leftToRight";
        alignment = "left";
      };
    };
  };
}
