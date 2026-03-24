{
  flake.modules.homeManager.nodejs = { pkgs, ... }: {
    home.packages = with pkgs; [
      nodejs_25
      prisma
      bun
    ];
  };
}