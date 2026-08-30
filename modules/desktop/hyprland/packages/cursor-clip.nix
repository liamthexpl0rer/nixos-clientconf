{
  flake.modules.homeManager.hyprland = { pkgs, lib, ... }: {
    wayland.windowManager.hyprland.settings.on = {
      _args = [
        "hyprland.start"
        (lib.generators.mkLuaInline ''
                    function()
                      hl.exec_cmd("cursor-clip --daemon")
          	        end
        '')
      ];
    };

    home.packages = with pkgs; [
      wl-clipboard
      cursor-clip
    ];
  };
}
