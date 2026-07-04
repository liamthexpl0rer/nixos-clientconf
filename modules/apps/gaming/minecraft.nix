{
  flake.modules.nixos.minecraft = {
    # Install flatpak packages
    services.flatpak.packages = [
      "com.modrinth.ModrinthApp"
    ];

    services.flatpak.overrides = {
      "com.modrinth.ModrinthApp" = {
        Context.sockets = [
          "x11"
          "!wayland"
        ];
      };
    };
  };
}
