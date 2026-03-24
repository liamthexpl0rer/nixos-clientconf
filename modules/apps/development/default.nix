{
  flake.modules.homeManager.dev = { pkgs, ... }: {
    home.packages = with pkgs; [
      jetbrains.webstorm
    ];

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;
  };
}
