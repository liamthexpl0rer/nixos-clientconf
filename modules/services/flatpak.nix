{ inputs, ... }: {

  flake.modules.nixos.flatpak = {
    imports = [
      inputs.nix-flatpak.nixosModules.nix-flatpak
    ];

    # Enable & configure flatpak
    services.flatpak = {
      enable = true;

      update.auto = {
        enable = true;
        onCalendar = "weekly";
      };

      overrides.global = {
        Context.filesystems = [
          "/nix/store:ro"
          "/run/current-system/sw/share/X11/fonts:ro"
          "$HOME/.local/share/fonts:ro"
          "$HOME/.icons:ro"
        ];
      };
    };
  };
}
