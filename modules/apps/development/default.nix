{
  flake.modules.homeManager.dev = { pkgs, ... }: {
    home.packages = with pkgs; [
      nodejs_25
      jetbrains.webstorm
    ];

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;
  };
}
