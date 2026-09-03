{
  flake.modules.homeManager.social = { pkgs, ... }: {
    home.packages = with pkgs; [
      element-desktop
      mumble
      signal-desktop
      stoat-desktop
    ];
  };
}
