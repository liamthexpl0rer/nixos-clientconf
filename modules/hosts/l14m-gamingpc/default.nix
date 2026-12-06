{
  config,
  pkgs,
  lib,
  ...
}:
{

  flake.modules.nixos."hosts/l14m-gamingpc" = {
    imports = [
      # Include the results of the hardware scan.
      ./_hardware-configuration.nix
    ]
    ++ (with config.flake.modules.nixos; [
      # Modules (nixos/flake)
      flatpak

      # Desktop Environment
      hyprland

      # Application Groups
      social-gaming
      amdgpu
      office

      # Applications
      openrgb
      rustdesk
      vpn

      # Gaming
      sunshine
      steam
      hytale
      star-citizen

      # Users
      l14m
    ]);

    home-manager.users.l14m = {
      imports = with config.flake.modules.homeManager; [
        base

        # Desktop Environment
        hyprland

        # Application Groups
        office
        social

        # Gaming Applications
        trucky
        kocity
        # openrct2
        ed-tools
        r2modman
        radicle-node
        sunshine
        # minecraft

        # Single Applications
        # obs
        wine
        brave
        nitrokey-app2
        easyeffects
        filezilla
        vscodium
      ];
      home.stateVersion = "26.05";
    };

    # Mounting Drives
    fileSystems."/mnt/outsource" = {
      device = "/dev/disk/by-uuid/de9f32e5-fc45-4ab2-909b-cda7eae83e76";
      fsType = "ext4";
      options = [
        # If you don't have this options attribute, it'll default to "defaults"
        # boot options for fstab. Search up fstab mount options you can use
        "nofail" # Prevent system from failing if this drive doesn't mount
      ];
    };

    nixpkgs.config = {
      allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "edhm-ui"
          "knockoutcitylauncher"
          "libsciter"
        ];
      permittedInsecurePackages = [ "radicle-node-1.10.3" ];
    };

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "26.05"; # Did you read the comment?
  };
}
