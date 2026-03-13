{ inputs, ... }: {
  flake.modules.nixos.plasma = { pkgs, ... }: {
    # Enable the KDE Plasma Desktop Environment.
    services.desktopManager.plasma6.enable = true;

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
  };

  flake.modules.homeManager.plasma = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];
    programs.plasma.enable = true;
  };
}
