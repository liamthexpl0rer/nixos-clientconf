{
  flake.modules.nixos.base = { hostConfig, ... }: {
    networking = {
      hostName = hostConfig.name;

      networkmanager = {
        enable = true;
      };
      useDHCP = false;
    };

    systemd = {
      services.NetworkManager-wait-online.enable = false;
      network.wait-online.enable = false;
    };

    services.resolved = {
      enable = true;
    };

    # Bluetooth
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };
        Policy = {
          AutoEnable = true;
        };
      };
    };
  };
}
