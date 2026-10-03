{
  flake.modules.homeManager.radicle-node = {
    programs.radicle = {
      enable = true;
      settings = {
        node = {
          alias = "liamthexpl0rer";
          connect = [
            "z6MkwJQ7dbrrfe2htxQTnxRtcTU4JwExiRutzKBPZZc5st6h@rad-p2p.liamthexpl0rer.de:8776"
          ];
        };
        preferredSeeds = [
          "z6MkwJQ7dbrrfe2htxQTnxRtcTU4JwExiRutzKBPZZc5st6h@rad-p2p.liamthexpl0rer.de:8776"
        ];
      };
    };
    services = {
      radicle.node.enable = true;
      ssh-agent.enable = true;
    };
    nixpkgs.config.permittedInsecurePackages = [ "radicle-node-1.10.3" ];
  };
}
