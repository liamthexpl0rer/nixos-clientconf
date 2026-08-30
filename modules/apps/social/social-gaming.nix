{
  flake.modules.nixos.social-gaming = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      stoat-desktop
    ];

    # Install flatpak packages
    services.flatpak.packages = [
      "info.mumble.Mumble"
      "com.teamspeak.TeamSpeak3"
      "dev.vencord.Vesktop"
    ];
  };
}
