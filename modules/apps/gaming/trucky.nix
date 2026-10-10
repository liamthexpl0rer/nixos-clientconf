{
  flake.modules.homeManager.trucky = { pkgs, inputs, ... }: {
    home.packages = [ pkgs.trucky ];
  };
}
