{
  flake.modules.nixos.social-gaming = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      stoat-desktop
    ];

    # Needed for currently existing issue. Electron needs to be updated by the stoat team.
    nixpkgs.config.permittedInsecurePackages = [
      "electron-38.8.4"
    ];

    # Install flatpak packages
    services.flatpak.packages = [
      "info.mumble.Mumble"
      "com.teamspeak.TeamSpeak3"
      "dev.vencord.Vesktop"
    ];
  };
}