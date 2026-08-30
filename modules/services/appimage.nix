{
  flake.modules.nixos.appimage = { pkgs, ... }: {
    # Enable AppImage support
    programs.appimage = {
      enable = true;
      binfmt = true;
    };

    environment.systemPackages = [ pkgs.appimageTools ];
  };
}
