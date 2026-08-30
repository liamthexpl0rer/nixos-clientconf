{ inputs, ... }: {

  flake.modules.homeManager.plasma = { pkgs, ... }: {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
    nixpkgs.overlays = [
      inputs.self.overlays.default
    ];

    home.packages = with pkgs; [
      tela-icon-theme
      colorfuldarkglobal6-kde
      local.styleglobal6-kde
    ];

    programs.plasma.workspace = {
      theme = "Amethyst";
      iconTheme = "Tela-dark";
      colorScheme = "StyleDarkCyanColor";
      windowDecorations = {
        library = "org.kde.kwin.aurorae.v2";
        theme = "__aurorae__svg__Colorful-Dark-Color-Aurorae-6";
      };
      cursor.theme = "WhiteSur-cursors";
    };
  };
}
