{
  flake.modules.nixos.openrgb = { pkgs, ... }: {
    # Enable OpenRGB service (needed for udev rules)
    services.hardware.openrgb = {
      enable = true;
      package = pkgs.openrgb-with-all-plugins;
    };
  };
}
