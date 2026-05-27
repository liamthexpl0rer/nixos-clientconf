{
  flake.modules.nixos.hyprland = { pkgs, lib, ... }: {
    # Install necessary programs
    services.upower.enable = true;
    services.gnome.gnome-keyring.enable = true;

    # Install fonts
    fonts.fontDir.enable = true;
    fonts.enableDefaultPackages = true;
    fonts.packages = with pkgs; [
      nerd-fonts.meslo-lg
    ];

    # Enable the Hyprland Desktop Environment
    programs.hyprland = {
      enable = true;
      withUWSM = true; # recommended for most users
    };
    services.dbus.implementation = lib.mkForce "dbus";
  };

  # Enable the home manager module
  flake.modules.homeManager.hyprland =  { pkgs, ... }: {
    wayland.windowManager.hyprland = {
      enable = true;
      configType = "lua";
      systemd = {
        enable = false;
        variables = [ "--all" ];
      };
      package = null;
      portalPackage = null;
    };
  };
}