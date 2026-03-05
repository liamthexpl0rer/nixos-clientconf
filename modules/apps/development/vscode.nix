{
  flake.modules.homeManager.dev = { pkgs, ... }: {
    programs.vscode = {
      enable = true;
      profiles.default = {
        extensions = with pkgs; [
            vscode-extensions.PKief.material-icon-theme
            vscode-extensions.Continue.continue
            vscode-extensions.ms-azuretools.vscode-docker
            vscode-extensions.ms-vscode-remote.remote-ssh
            vscode-extensions.ms-python.python
        ];
      };
    };
  };
}
