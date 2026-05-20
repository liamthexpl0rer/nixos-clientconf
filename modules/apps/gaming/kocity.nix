{
  flake.modules.homeManager.kocity =  { pkgs, ... }: {
    home.packages = [ pkgs.local.knockoutcitylauncher ];
  };
}