{
  flake.modules.homeManager.vscodium = { pkgs, ... }: {
    programs.vscodium = {
      enable = true;

      profiles.default = {
        extensions = with pkgs; [
          # Extensions needs to be packaged:
          # mistralai.mistral-vibe-code
          # Grafana.grafana-alloy
          vscode-extensions.ms-vscode-remote.remote-ssh
          vscode-extensions.pkief.material-icon-theme
          vscode-extensions.asvetliakov.vscode-neovim
          vscode-extensions.redhat.vscode-yaml
          vscode-extensions.jnoortheen.nix-ide
        ];
      };
    };
  };
}