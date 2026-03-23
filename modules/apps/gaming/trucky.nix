{
  flake.modules.homeManager.trucky = { pkgs, inputs, ... }: {
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    home.packages = [ pkgs.local.trucky ];
  };
}