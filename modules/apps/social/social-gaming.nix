{
  flake.modules.nixos.social-gaming = { pkgs, ... }: {
    # Install flatpak packages
    services.flatpak = {
      enable = true;
      packages = [
        "com.teamspeak.TeamSpeak3"
        "dev.vencord.Vesktop"
        "info.mumble.Mumble"
      ];
    };
  };
}
