{ inputs, ... }: {

  flake.modules.nixos.flatpak = {
    imports = [
      inputs.nix-flatpak.nixosModules.nix-flatpak
    ];

    # Configure flatpak
    services.flatpak = {
      uninstallUnmanaged = true;

      update = {
        onActivation = false;
        auto = {
          enable = true;
          onCalendar = "weekly";
        };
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
