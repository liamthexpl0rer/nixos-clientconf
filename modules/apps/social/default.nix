{
  flake.modules.nixos.social = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      stoat-desktop
    ];

    # Install flatpak packages
    services.flatpak.packages = [
      "im.fluffychat.Fluffychat"
      "dev.vencord.Vesktop"
      "com.obsproject.Studio"
    ];
  };
}
