{
  flake.modules.nixos.base =
    {
      inputs,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];

      # Bootloader
      environment.systemPackages = [
        # For debugging and troubleshooting Secure Boot.
        pkgs.sbctl
      ];

      # Lanzaboote currently replaces the systemd-boot module.
      # This setting is usually set to true in configuration.nix
      # generated at installation time. So we force it to false
      # for now.
      boot = {
        loader = {
          systemd-boot = {
            enable = lib.mkForce false;
            consoleMode = "max";
          };
          efi.canTouchEfiVariables = true;
        };
        lanzaboote = {
          enable = true;
          autoGenerateKeys.enable = true;
          autoEnrollKeys.enable = true;
          pkiBundle = "/var/lib/sbctl";
        };
      };

      # Use latest kernel.
      boot.kernelPackages = pkgs.linuxPackages_latest;

      # Automatic garbage collection
      nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d";
      };

      # Set your time zone.
      time.timeZone = "Europe/Berlin";

      # Select internationalisation properties.
      i18n.defaultLocale = "en_US.UTF-8";

      i18n.extraLocaleSettings = {
        LC_ADDRESS = "de_DE.UTF-8";
        LC_IDENTIFICATION = "de_DE.UTF-8";
        LC_MEASUREMENT = "de_DE.UTF-8";
        LC_MONETARY = "de_DE.UTF-8";
        LC_NAME = "de_DE.UTF-8";
        LC_NUMERIC = "de_DE.UTF-8";
        LC_PAPER = "de_DE.UTF-8";
        LC_TELEPHONE = "de_DE.UTF-8";
        LC_TIME = "de_DE.UTF-8";
      };

      # Configure keymap in X11
      services.xserver.xkb = {
        layout = "de";
        variant = "nodeadkeys";
      };

      # Configure console keymap
      console.keyMap = "de-latin1-nodeadkeys";

      # Enable sound with pipewire.
      services.pulseaudio.enable = false;
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        # If you want to use JACK applications, uncomment this
        #jack.enable = true;

        # use the example session manager (no others are packaged yet so this is enabled by default,
        # no need to redefine it in your config for now)
        #media-session.enable = true;
      };

      # Enable Hardware acceleration
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      # Enable flakes
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
}
