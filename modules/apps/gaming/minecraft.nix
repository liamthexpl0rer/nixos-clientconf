{
  flake.modules.nixos.minecraft = {
    # Install flatpak packages
    services.flatpak.packages = [
        "com.modrinth.ModrinthApp"
    ];
  };
}
