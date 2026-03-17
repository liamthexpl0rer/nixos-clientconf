{
  flake.modules.homeManager.dev = { pkgs, ... }: {
    programs.vscode = {
      enable = true;
      profiles.default = {
        extensions = with pkgs; [
            # Remote Tools
            vscode-extensions.ms-vscode-remote.remote-containers
            vscode-extensions.ms-vscode-remote.remote-ssh

            # Languages
            vscode-extensions.ms-python.python
            vscode-extensions.jnoortheen.nix-ide

            # Other
            vscode-extensions.pkief.material-icon-theme
            vscode-extensions.continue.continue
            vscode-extensions.ms-azuretools.vscode-docker
        ];
      };
    };
  };
}
