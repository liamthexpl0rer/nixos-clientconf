{
  flake.modules.nixos.steam = {pkgs, ... }: {
    # Install flatpak packages
    services.flatpak.packages = [
        "com.rustdesk.RustDesk"
    ];
  };
}