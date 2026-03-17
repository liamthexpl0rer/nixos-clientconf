{
  flake.modules.homeManager.r2modman = { pkgs, ... }: {
    home.packages = with pkgs; [
      r2modman
    ];
  };
}
