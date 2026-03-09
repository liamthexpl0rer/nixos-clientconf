topLevel: {

  flake.modules.homeManager.git = { config, ... }: {
    programs.git = {
      enable = true;
      settings = {
        user = {
          inherit (topLevel.config.flake.meta.users.${config.home.username}.git) username;
          inherit (topLevel.config.flake.meta.users.${config.home.username}.git) email;
          inherit (topLevel.config.flake.meta.users.${config.home.username}.git) signingkey;
        };
        init =  {
            defaultBranch = "main";
        };
        commit = {
          gpgsign = true;
        };
        gpg = {
          format = "ssh";
        };
      };
    };
  };
}
