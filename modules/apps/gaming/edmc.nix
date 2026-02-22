{
  flake.modules.nixos.edmc =  {
    # Install flatpak packages
    services.flatpak.packages = [
        "io.edcd.EDMarketConnector"
    ];

    # Flatpak overrides
    services.flatpak.overrides = {
      "io.edcd.EDMarketConnector".Context = {
        filesystems = [
          "/mnt/outsource/exthome/Games/SteamLibrary/steamapps/compatdata/359320/pfx/drive_c/users/steamuser/Saved Games/Frontier Developments/Elite Dangerous/:ro"
        ];
      };
    };
  };
}
