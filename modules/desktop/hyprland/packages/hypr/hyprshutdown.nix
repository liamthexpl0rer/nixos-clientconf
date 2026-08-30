{
  flake.modules.nixos.hyprland = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.hyprshutdown ];
  };
}
