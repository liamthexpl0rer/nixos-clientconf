{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    home.packages = with pkgs; [
      wl-clipboard
    ];
    programs.kitty.enable = true;
    services.hyprpolkitagent.enable = true;
  };
}