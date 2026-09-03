{
  flake.modules.homeManager.obs = { pkgs, ... }: {
    home.packages = [ pkgs.obs-studio ];
  };
}
