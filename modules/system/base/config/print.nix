{
  flake.modules.nixos.base = { pkgs, ... }: {
    nixpkgs.config.allowUnfree = true;

    # Configure network auto-discovery
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      nssmdns6 = true;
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

    # Configure SANE for scanning
    hardware.sane = {
      enable = true;
      extraBackends = with pkgs; [
        sane-airscan
        hplipWithPlugin
      ];
    };
    services.udev.packages = [ pkgs.sane-airscan ];
    services.ipp-usb.enable = true;

    # Install GUI
    environment.systemPackages = [ pkgs.simple-scan ];
    programs.system-config-printer.enable = true;
  };
}
