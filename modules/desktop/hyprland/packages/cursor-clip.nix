{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings = {
      exec-once = [ "cursor-clip --daemon" ];
    };

    home.packages = with pkgs; [
      wl-clipboard
      cursor-clip
    ];
  };
}