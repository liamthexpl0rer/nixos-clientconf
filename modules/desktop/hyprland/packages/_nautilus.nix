{
  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland.settings =
      let
        b = key: dispatcher: {
          _args = [
            key
            (lib.generators.mkLuaInline dispatcher)
          ];
        };
        bo = key: dispatcher: opts: {
          _args = [
            key
            (lib.generators.mkLuaInline dispatcher)
            (lib.generators.mkLuaInline opts)
          ];
        };
      in
      {
        window_rule = [
          {
            match.class = "org.gnome.Nautilus";
            float = true;
          }
        ];
        bind = [
          (b "SUPER + E" "hl.dsp.exec_cmd(\"nautilus\")")
        ];
      };
    home.packages = [ pkgs.nautilus ];
  };
}
