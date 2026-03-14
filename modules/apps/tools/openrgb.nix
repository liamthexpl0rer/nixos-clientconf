{
  flake.modules.nixos.openrgb = { pkgs, ... }: {
    environment.systemPackages =  [
      pkgs.openrgb-with-all-plugins
    ];
    # Enable OpenRGB service (needed for udev rules)
    services.hardware.openrgb.enable = true;
  };
}