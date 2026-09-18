{
  flake.modules.nixos.hytale = { pkgs, ... }: {
    # Install flatpak packages
    services.flatpak.packages = [
      rec {
        appId = "com.hytale.Launcher";
        sha256 = "i29JE2/avKl+6DpwzD5HcHGMFr3RGeFZzqE/iJAuWiQ=";
        bundle = "${pkgs.fetchurl {
          url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak";
          inherit sha256;
        }}";
      }
    ];
  };
}
