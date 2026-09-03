{
  flake.modules.homeManager.radicle-node = {
    programs.radicle.enable = true;

    services = {
      radicle.node.enable = true;
      ssh-agent.enable = true;
    };
  };
}
