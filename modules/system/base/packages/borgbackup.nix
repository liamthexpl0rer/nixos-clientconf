{
  flake.modules.nixos.base =
    {
      lib,
      pkgs,
      config,
      options,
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
      systemd.services.borgbackup-job-home = {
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
      services.borgbackup.jobs.home = {
        paths = map (user: config.users.users.${user}.home) config.backupUsers;
        repo = "/mnt/backups/${hostConfig.name}";
        exclude = [
          "/home/*/Downloads"
          "/home/*/EDHM_UI"

          # Caches
          "/home/*/.cache"
          "/home/*/.var/app/*/cache"

          # Trash
          "/home/*/.local/share/Trash"
          "/home/*/.var/app/*/data/Trash"

          # Flatpak installations
          "/home/*/.local/share/flatpak"

          # VMs and containers
          "/home/*/.local/share/containers"
          "/home/*/.local/share/libvirt"
        ];
        extraCreateArgs = [ "--exclude-caches" ];
        encryption.mode = "none";
        prune.keep = {
          daily = 7;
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
