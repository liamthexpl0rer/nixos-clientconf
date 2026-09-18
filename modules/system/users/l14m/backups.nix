{
  flake.modules.nixos.l14m =
    {
      pkgs,
      config,
      hostConfig,
      ...
    }:
    {
      # SOPS secrets
      sops = {
        secrets."backup/smb-nas/password" = { };
        templates."borgbackup.env".content = ''
          username=backupuser
          password=${config.sops.placeholder."backup/smb-nas/password"}
        '';
      };

      # Mount SMB share
      environment.systemPackages = [ pkgs.cifs-utils ];
      fileSystems."/mnt/backups" = {
        device = "//unraid.home.arpa/backups/clients";
        fsType = "cifs";
        options = [
          "credentials=${config.sops.templates."borgbackup.env".path}"
          "x-systemd.automount"
          "noauto"
          "_netdev"
        ];
      };

      # Edit systemd service to catch-up
      systemd.services.borgbackup-job-home-l14m = {
        unitConfig.RequiresMountsFor = [ "/mnt/backups" ];
        wants = [ "network-online.target" ];
        after = [ "network-online.target" ];
        serviceConfig = {
          Restart = "on-failure";
          RestartSec = "15min";
        };
        startLimitIntervalSec = 0; # don't give up after a few failed restarts
      };

      # Configure backups
      services.borgbackup.jobs.home-l14m = {
        paths = "/home/jlk";
        exclude = [
          "/home/l14m/Downloads"
          "/home/l14m/EDHM_UI"

          # Caches
          "/home/l14m/.cache"
          "/home/l14m/.var/app/*/cache"

          # Trash
          "/home/l14m/.local/share/Trash"
          "/home/l14m/.var/app/*/data/Trash"

          # Flatpak installations
          "/home/l14m/.local/share/flatpak"

          # VMs and containers
          "/home/l14m/.local/share/containers"
          "/home/l14m/.local/share/libvirt"
        ];
        extraCreateArgs = [ "--exclude-caches" ];
        encryption.mode = "none";
        repo = "/mnt/backups/${hostConfig.name}";
        prune.keep = {
          weekly = 4;
          monthly = 6;
        };
        compression = "auto,zstd";
        startAt = "Sun *-*-* 00:00:00";
        persistentTimer = true;
        preHook = ''
          if ! ${pkgs.procps}/bin/pgrep -f 'borg (mount|serve|list|extract|check)' >/dev/null; then
            borg break-lock "$BORG_REPO" || true
          fi
        '';
      };
    };
}
