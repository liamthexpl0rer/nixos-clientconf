{
  flake.modules.nixos.office =  {
    # Install flatpak packages
    services.flatpak.packages = [
      "org.onlyoffice.desktopeditors"
      "md.obsidian.Obsidian"
      "org.mozilla.Thunderbird"
    ];
  };

  flake.modules.homeManager.office = { pkgs, ... }: {
    home.packages = with pkgs; [
      tutanota-desktop
    ];
  };
}
