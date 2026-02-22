{
  flake.modules.nixos.print =  {
    services.printing.enable = true;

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
