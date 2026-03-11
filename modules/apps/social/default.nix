{
  flake.modules.nixos.social = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      stoat-desktop
    ];

    # Install flatpak packages
    services.flatpak.packages = [
      "info.mumble.Mumble"
      "im.riot.Riot"
      "dev.vencord.Vesktop"
      "com.obsproject.Studio"
    ];
  };
}
