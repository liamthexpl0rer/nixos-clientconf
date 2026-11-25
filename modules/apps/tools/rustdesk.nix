{
  flake.modules.nixos.rustdesk = {
    services.flatpak = {
      enable = true;

      # Install flatpak packages
      packages = [
        "com.rustdesk.RustDesk"
      ];
    };
  };
}


