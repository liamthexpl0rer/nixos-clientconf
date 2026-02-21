{
  flake.modules.nixos.steam =  {
    # Install flatpak packages
    services.flatpak.packages = [
        "com.valvesoftware.Steam"
        "com.valvesoftware.Steam.CompatibilityTool.Proton-GE"
        "com.valvesoftware.Steam.Utility.steamtinkerlaunch"
    ];

    # Flatpak overrides
    services.flatpak.overrides = {
      "com.valvesoftware.Steam".Context = {
        filesystems = [
          "/mnt/outsource/exthome/Games/SteamLibrary/:rw"
        ];
      };
    };
  };
}
