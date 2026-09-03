{
  flake.modules.homeManager.rustdesk = { pkgs, ... }: {
    home.packages = [ pkgs.rustdesk ];
  };
}
