{
  flake.modules.nixos.office = {
    # Install flatpak packages
    services.flatpak = {
      enable = true;
      packages = [
        "io.anytype.anytype"
        "org.onlyoffice.desktopeditors"
      ];
    };
  };
  flake.modules.homeManager.office = { pkgs, ... }: {
    home.packages = with pkgs; [
      thunderbird
      libreoffice
    ];
    services.nextcloud-client = {
      enable = true;
      startInBackground = true;
    };
  };
}
