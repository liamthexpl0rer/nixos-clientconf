{
  flake.modules.nixos.base =  { pkgs, ... }: {
    # Configure network auto-discovery
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    # Configure CUPS for printing
    services.printing = {
      enable = true;
      drivers = with pkgs; [
        cups-filters
        cups-browsed
        hplip
      ];
    };

    # Adding printers
    hardware.printers = {
      ensureDefaultPrinter = "HP_Laser_MFP_135w";
      ensurePrinters = [
        {
          deviceUri = "ipp://192.168.178.71/ipp/print";
          location = "Living room";
          name = "HP_Laser_MFP_135w";
          model = "drv:///sample.drv/laserjet.ppd";
        }
      ];
    };
  };
}
