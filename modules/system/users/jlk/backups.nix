{
  flake.modules.nixos.jlk =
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
      systemd.services.borgbackup-job-home-jlk = {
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
      services.borgbackup.jobs.home-jlk = {
        paths = "/home/jlk";
        exclude = [
          "/home/jlk/Downloads"
          "/home/jlk/EDHM_UI"

          # Caches
          "/home/jlk/.cache"
          "/home/jlk/.var/app/*/cache"

          # Trash
          "/home/jlk/.local/share/Trash"
          "/home/jlk/.var/app/*/data/Trash"

          # Flatpak installations
          "/home/jlk/.local/share/flatpak"

          # VMs and containers
          "/home/jlk/.local/share/containers"
          "/home/jlk/.local/share/libvirt"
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
