{
  flake.modules.nixos.social = {
    services.flatpak.packages = [
      "im.riot.Riot"
      "org.signal.Signal"
    ];
  };
}