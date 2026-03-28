{
  flake.modules.nixos.social = {
    services.flatpak.packages = [
      "im.riot.Riot"
      "org.signal.Signal"
    ];

    services.flatpak.overrides = {
      "org.signal.Signal".Context.Environment = [
          "SIGNAL_PASSWORD_STORE=gnome-libsecret"
      ];
    };
  };
}