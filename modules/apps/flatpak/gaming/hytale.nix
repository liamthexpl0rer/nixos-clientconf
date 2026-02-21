{
  flake.modules.nixos.hytale =  { pkgs, ... }: {
    # Install flatpak packages
    services.flatpak.packages = [
      rec {
        appId = "com.hytale.Launcher";
        sha256 = "OyKzn9RJWlEiY2e2VVMQ96dYWDN1r6kEez81EWSjT1Y=";
        bundle = "${pkgs.fetchurl {
          url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak";
          inherit sha256;
        }}";
      }
    ];
  };
}
