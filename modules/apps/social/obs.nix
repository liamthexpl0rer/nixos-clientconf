{
  flake.modules.nixos.obs = {
    services.flatpak.packages = [
      "com.obsproject.Studio"
    ];
  };
}
