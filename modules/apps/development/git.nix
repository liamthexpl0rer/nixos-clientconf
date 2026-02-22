topLevel: {

  flake.modules.homeManager.dev = { config, ... }: {
    programs.git = {
      enable = true;
      settings = {
        user = {
          inherit (topLevel.config.flake.meta.users.${config.home.username}.git) username;
          inherit (topLevel.config.flake.meta.users.${config.home.username}.git) email;
        };
        init =  {
            defaultBranch = "main";
        };
      };
    };
  };
}
