{
  flake.modules.nixos.social-gaming = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      stoat-desktop
    ];

    # Install flatpak packages
    services.flatpak.packages = [
      "info.mumble.Mumble"
      "dev.vencord.Vesktop"
    ];
  };
}