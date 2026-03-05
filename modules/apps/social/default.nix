{
  flake.modules.nixos.social = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      stoat-desktop
    ];

    # Install flatpak packages
    services.flatpak.packages = [
      "com.teamspeak.TeamSpeak"
      "dev.vencord.Vesktop"
      "com.obsproject.Studio"
    ];
  };
}
