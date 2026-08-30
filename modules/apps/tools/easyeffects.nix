{
  flake.modules.homeManager.easyeffects = { pkgs, ... }: {
    home.packages = with pkgs; [
      easyeffects
    ];
  };
}
