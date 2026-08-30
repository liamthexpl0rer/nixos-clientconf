{
  flake.modules.homeManager.c64-tools = { pkgs, ... }: {
    home.packages = with pkgs; [
      opencbm
      vice
    ];
  };
}
