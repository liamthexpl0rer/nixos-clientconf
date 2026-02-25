{
  flake.modules.nixos.steam = {pkgs, ... }: {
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

          # For r2modman
          "/home/jlk/.config/r2modmanPlus-local/:rw"
        ];
      };
    };

    environment.systemPackages = with pkgs; [
      steam-devices-udev-rules
    ];
  };
}
