{
  flake.modules.homeManager.social = { pkgs, ... }: {
    home.packages = with pkgs; [
      element-desktop
      signal-desktop
      stoat-desktop
    ];
  };
}
