{
  flake.modules.nixos.office =  {
    # Install flatpak packages
    services.flatpak.packages = [
      "org.onlyoffice.desktopeditors"
      "md.obsidian.Obsidian"
      "org.mozilla.Thunderbird"
    ];
  };
}
