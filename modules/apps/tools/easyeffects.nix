{
  flake.modules.homeManager.easyeffects = { pkgs, ... }: {
    home.packages = [ pkgs.easyeffects ];
  };
}
