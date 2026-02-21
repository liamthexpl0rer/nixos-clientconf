{
  flake.modules.nixos.social =  {
    # Install flatpak packages
    services.flatpak.packages = [
      "im.fluffychat.Fluffychat"
      "dev.vencord.Vesktop"
      "com.obsproject.Studio"
    ];
  };
}
