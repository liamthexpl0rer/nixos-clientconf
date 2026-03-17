{
  flake.modules.nixos.pikabackup = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      pika-backup
    ];
    services.gvfs.enable = true;
  };
}
