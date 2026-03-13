{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    home.packages = with pkgs; [
      wl-clipboard
    ];

    programs.kitty.enable = true;

    wayland.windowManager.hyprland = {
      enable = true;
      systemd = {
        enable = false;
        variables = [ "--all" ];
      };
      package = null;
      portalPackage = null;
    };
  };
}