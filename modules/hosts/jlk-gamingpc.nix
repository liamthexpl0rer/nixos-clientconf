{ config, pkgs, ... }: {

  flake.modules.nixos."hosts/jlk-gamingpc" = { pkgs, ... }: {
    imports = with config.flake.modules.nixos; [
        # Modules (nixos/flake)
        base
        zsh
        flatpak

        # Modules (flatpak)
        pikabackup
        social
        office
        steam
        hytale

        # Users
        jlk
    ];

    # Mounting Drives
    fileSystems."/mnt/outsource" = {
      device = "/dev/disk/by-uuid/de9f32e5-fc45-4ab2-909b-cda7eae83e76";
      fsType = "ext4";
      options = [ # If you don't have this options attribute, it'll default to "defaults"
        # boot options for fstab. Search up fstab mount options you can use
        "nofail" # Prevent system from failing if this drive doesn't mount
      ];
    };

    # Exclude KDE Plasma Applications
    environment.plasma6.excludePackages = with pkgs; [
      kdePackages.discover
      kdePackages.elisa
      kdePackages.kdepim-runtime
      kdePackages.kmahjongg
      kdePackages.kmines
      kdePackages.konversation
      kdePackages.kpat
      kdePackages.ksudoku
      kdePackages.ktorrent
      mpv
    ];

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable policies for chromium based browsers
    programs.chromium.enable = true;

    # Enable AppImage support
    programs.appimage = {
      enable = true;
      binfmt = true;
    };

    # Enable OpenRGB (needed for udev rules)
    services.hardware.openrgb.enable = true;

    # List packages installed in system profile. To search, run:
    # $ nix search wget
    environment.systemPackages = with pkgs; [
      # Essential
      git
      bind
      tree
      unzip

      # Wine Stuff
      wineWow64Packages.stable
      winetricks

      # Other
      steam-devices-udev-rules
    ];

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "25.11"; # Did you read the comment?
  };
}
