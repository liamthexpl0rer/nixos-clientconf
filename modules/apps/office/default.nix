{
  flake.modules.nixos.office =  {
    # Install flatpak packages
    services.flatpak.packages = [
      "org.onlyoffice.desktopeditors"
      "org.mozilla.Thunderbird"
      "io.anytype.anytype"
    ];
  };
}
