{
  flake.modules.homeManager.hyprland = {
    programs.kitty.enable = true;
    services = {
      hyprpolkitagent.enable = true;
      xembed-sni-proxy.enable = true;
    };
  };
}
