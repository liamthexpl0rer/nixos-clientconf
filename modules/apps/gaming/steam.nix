{
  flake.modules.nixos.steam = { pkgs, ... }: {
    services.flatpak = {
      enable = true;

      # Install flatpak packages
      packages = [
        "com.valvesoftware.Steam"
        "com.valvesoftware.Steam.CompatibilityTool.Proton-GE"
        "com.valvesoftware.Steam.Utility.steamtinkerlaunch"
      ];

      # Flatpak overrides
      overrides = {
        "com.valvesoftware.Steam".Context = {
          filesystems = [
            "/mnt/outsource/exthome/Games/SteamLibrary/:rw"

            # For r2modman
            "~/.config/r2modmanPlus-local/:rw"

            # For EDHM
            "~/EDHM_UI/:ro"
          ];
        };
      };
    };

    # Install required udev rules
    environment.systemPackages = with pkgs; [
      steam-devices-udev-rules
    ];
  };
}
