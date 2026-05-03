{
  flake.modules.nixos.rustdesk = {pkgs, ... }: {
    # Install flatpak packages
    services.flatpak.packages = [
        "com.rustdesk.RustDesk"
    ];
  };
}