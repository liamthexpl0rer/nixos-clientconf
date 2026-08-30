{
  flake.modules.homeManager.openrct2 = { pkgs, ... }: {
    home.packages = [ pkgs.openrct2 ];
  };
}
