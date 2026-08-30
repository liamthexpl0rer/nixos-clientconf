{ inputs, ... }: {

  flake.modules.nixos.star-citizen = {
    imports = [
      inputs.nix-citizen.nixosModules.default
    ];

    # Cachix setup
    nix.settings = {
      substituters = [ "https://nix-citizen.cachix.org" ];
      trusted-public-keys = [ "nix-citizen.cachix.org-1:lPMkWc2X8XD4/7YPEEwXKKBg+SVbYTVrAaLA2wQTKCo=" ];
    };

    programs.rsi-launcher = {
      # Enables the star citizen module
      enable = true;

      location = "/mnt/outsource/exthome/Games/star-citizen/";

      # Additional commands before the game starts
      preCommands = ''
        export DXVK_HUD=compiler;
        export MANGO_HUD=1;

        # Work around a suspected winebus.sys HID report-descriptor parsing bug for the
        # Saitek/Mad Catz X-56 Rhino (vendor 0738): the default hidraw backend detects the
        # device but produces no input. Force winebus onto its SDL/evdev fallback path instead
        # (requires the ID_INPUT_JOYSTICK udev rule below to also be present).
        # See https://github.com/LovingMelody/nix-citizen/issues/108
        wine reg add 'HKLM\System\CurrentControlSet\Services\winebus' /v DisableHidraw /t REG_DWORD /d 1 /f
        wine reg add 'HKLM\System\CurrentControlSet\Services\winebus' /v "Enable SDL" /t REG_DWORD /d 1 /f
      '';
    };
    nixpkgs.config.allowUnfree = true;

    services.udev.extraRules = ''
      # nix-citizen's lug-helper udev rule only covers 231d/3344/044f (VKB/Virpil/Thrustmaster) for
      # hidraw `uaccess`. Extend it to Mad Catz/Saitek (0738, e.g. X-56 Rhino). Kept for hygiene, but
      # by itself this does not fix #108 (already tested equivalent, no effect).
      # See https://github.com/LovingMelody/nix-citizen/issues/108
      KERNEL=="hidraw*", ATTRS{idVendor}=="0738", ATTRS{idProduct}=="*", MODE="0660", TAG+="uaccess"

      # Saitek/Mad Catz controllers are known to not get ID_INPUT_JOYSTICK set automatically,
      # which SDL2's evdev joystick backend requires to recognize a device as a joystick at all.
      # Needed for winebus's SDL/evdev fallback path above to see the X-56 Stick.
      SUBSYSTEM=="input", ATTRS{idVendor}=="0738", ATTRS{idProduct}=="2221|a221", ENV{ID_INPUT_JOYSTICK}="1"
    '';
  };
}
