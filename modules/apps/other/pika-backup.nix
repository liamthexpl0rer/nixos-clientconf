{
  flake.modules.nixos.pikabackup = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      gnome.gvfs
    ];

    # Install flatpak packages
    services.flatpak.packages = [
        "org.gnome.World.PikaBackup"
    ];

    # Flatpak overrides
    services.flatpak.overrides = {
      "org.gnome.World.PikaBackup".Context = {
        filesystems = [
          "host-etc:ro"
        ];
      };
    };
  };
}
