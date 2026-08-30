{
  flake.modules.homeManager.nitrokey-app2 = { pkgs, ... }: {
    home.packages = with pkgs; [
      nitrokey-app2
    ];
  };
}
