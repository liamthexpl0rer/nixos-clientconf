{ config, pkgs, ... }: {

  flake.modules.nixos."hosts/l14m-gamingpc" = { pkgs, ... }: {
    imports = [
      # Include the results of the hardware scan.
      ./_hardware-configuration.nix
    ] ++ (with config.flake.modules.nixos; [
        # Modules (nixos/flake)
        base
        flatpak

        # Desktop Environment
        hyprland

        # Application Groups
        social-gaming
        office
        social

        # Applications
        pikabackup
        rustdesk
        openrgb
        obs

        # Gaming
        steam
        hytale
        minecraft
        star-citizen

        # Users
        jlk
    ]);

    home-manager.users.jlk = {
      imports = with config.flake.modules.homeManager; [
        base

        # Desktop Environment
        hyprland

        # Application Groups
        office

        # Gaming Applications
        trucky
        kocity
        ed-tools
        r2modman

        # Development Tools
        dev

        # Single Applications
        wine
        brave
        packettracer
        nitrokey-app2
        easyeffects
        filezilla
      ];
      home.stateVersion = "25.11";
    };

    # Mounting Drives
    fileSystems."/mnt/outsource" = {
      device = "/dev/disk/by-uuid/de9f32e5-fc45-4ab2-909b-cda7eae83e76";
      fsType = "ext4";
      options = [ # If you don't have this options attribute, it'll default to "defaults"
        # boot options for fstab. Search up fstab mount options you can use
        "nofail" # Prevent system from failing if this drive doesn't mount
      ];
    };

    # Fixing bluetooth kernel issue (should be removed when fixed)
    boot.kernelPatches = [
    {
      name = "Bluetooth: btmtk: accept too short WMT FUNC_CTRL events";
      patch = pkgs.fetchurl {
        url = "https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git/patch/?id=162b1adeb057d28ad84fd8a03f3c50cf08db5c62";
        hash = "sha256-ij0hQmC0U++AdXWQy6nycnDe6z4yaMoQIrSiLal5DHc=";
      };
    }
  ];

    # Enable policies for chromium based browsers
    programs.chromium.enable = true;

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "25.11"; # Did you read the comment?
  };
}
