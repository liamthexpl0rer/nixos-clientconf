{ config, pkgs, ... }: {

  flake.modules.nixos."hosts/l14m-laptop" = { pkgs, ... }: {
    imports = [
      # Include the results of the hardware scan.
      ./_hardware-configuration.nix
    ] ++ (with config.flake.modules.nixos; [
        # Modules (nixos/flake)
        base
        flatpak

        # Desktop Environment (plasma and/or hyprland)
        hyprland

        # Application Groups
        office
        social

        # Applications
        pikabackup
        minecraft
        virt-manager

        # Users
        jlk
    ]);

    home-manager.users.jlk = {
      imports = with config.flake.modules.homeManager; [
        base

        # Desktop Environment (plasma and/or hyprland)
        hyprland

        # Application Groups
        ai
        dev
        office

        # Single Applications
        wine
        brave
        nitrokey-app2
        packettracer # .deb file needs to be downloaded first!
        filezilla
      ];
      home.stateVersion = "25.11";
    };

    # Enable Tailscale
    services.tailscale.enable = true;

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
