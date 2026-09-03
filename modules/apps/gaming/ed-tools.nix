{
  flake.modules.homeManager.ed-tools = { pkgs, ... }: {
    home.packages = with pkgs; [
      edhm-ui
      edmarketconnector
      ed-odyssey-materials-helper
    ];
  };
}
