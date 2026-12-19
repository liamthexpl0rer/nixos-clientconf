{
  flake.modules.homeManager.kocity = { pkgs, ... }: {
    home.packages = [ pkgs.pirate-radio-launcher ];
  };
}
