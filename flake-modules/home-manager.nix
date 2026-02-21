{ inputs, ... }: {

  flake = {
    # Reusable Home Manager module.
    homeModules.bash= { pkgs, ... }: {
      programs.zsh = {
        enable = true;
        enableCompletion = true;
        enableBashCompletion = true;
        autosuggestions.enable = true;
        syntaxHighlighting.enable = true;
        histSize = 10000;

        shellAliases = {
          ll = "ls -l";
          update = "sudo nixos-rebuild switch";
        };
      };
      home.packages = [ pkgs.hello ];
    };

    # Concrete Home Manager configuration.
    homeConfigurations.jlk = inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = import inputs.nixpkgs { system = "x86_64-linux"; };
      modules = [
        inputs.self.homeModules.zsh
        ../modules/home.nix
      ];
    };
  };
}
