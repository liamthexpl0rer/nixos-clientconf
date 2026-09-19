{
  flake.modules.nixos.office = {
    # Install flatpak packages
    services.flatpak = {
      enable = true;
      packages = [
        "org.onlyoffice.desktopeditors"
      ];
    };
  };
  flake.modules.homeManager.office = { pkgs, ... }: {
    home.packages = with pkgs; [
      thunderbird
      libreoffice
    ];
    programs.joplin-desktop.enable = true;
    services.nextcloud-client = {
      enable = true;
      startInBackground = true;
    };
  };
}
