{
  flake.modules.homeManager.filezilla = { pkgs, ... }: {
    home.packages = with pkgs; [
      filezilla
    ];
  };
}
