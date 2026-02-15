{ pkgs, ... }:

{
  # Install nix-flatpak
  imports = [
    (fetchGit {
      url = "https://github.com/gmodena/nix-flatpak.git";
      rev = "440818969ac2cbd77bfe025e884d0aa528991374";
    } + "/modules/nixos.nix")
  ];

  # Enable & configure flatpak
  services.flatpak.enable = true;
  services.flatpak.update.auto = {
    enable = true;
    onCalendar = "weekly";
  };

  # Install flatpak packages
  services.flatpak.packages = [
    # Backups
    "org.gnome.World.PikaBackup"

    # Office
    "org.onlyoffice.desktopeditors"
    "md.obsidian.Obsidian"
    "org.mozilla.Thunderbird"

    # Gaming
    "com.valvesoftware.Steam"
    "com.valvesoftware.Steam.CompatibilityTool.Proton-GE"
    "com.valvesoftware.Steam.Utility.steamtinkerlaunch"
    "io.edcd.EDMarketConnector"
    # Hytale
    rec {
    appId = "com.hytale.Launcher";
    sha256 = "OyKzn9RJWlEiY2e2VVMQ96dYWDN1r6kEez81EWSjT1Y=";
    bundle = "${pkgs.fetchurl {
      url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak";
      inherit sha256;
    }}";
  }

    # Social
    "im.fluffychat.Fluffychat"
    "dev.vencord.Vesktop"
    "com.obsproject.Studio"
  ];

  # Flatpak overrides
  services.flatpak.overrides = {
    "org.gnome.World.PikaBackup".Context = {
      filesystems = [
        "host-etc:ro"
      ];
    };
    "com.valvesoftware.Steam".Context = {
      filesystems = [
        "/mnt/outsource/exthome/Games/SteamLibrary/:rw"
      ];
    };
    "io.edcd.EDMarketConnector".Context = {
      filesystems = [
        "/mnt/outsource/exthome/Games/SteamLibrary/steamapps/compatdata/359320/pfx/drive_c/users/steamuser/Saved Games/Frontier Developments/Elite Dangerous/:ro"
      ];
    };
  };
}
