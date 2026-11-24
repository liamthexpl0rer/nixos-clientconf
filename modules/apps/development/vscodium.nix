{
  flake.modules.homeManager.vscodium = { pkgs, ... }: {
    programs.vscodium = {
      enable = true;

      profiles.default = {
        extensions = with pkgs; [
          # Extensions needs to be packaged =
          # eenaree.webstorm-new-dark
          # radicle-ide-plugins-team.radicle
          vscode-extensions.grafana.grafana-alloy
          vscode-extensions.ms-vscode-remote.remote-ssh
          vscode-extensions.pkief.material-icon-theme
          vscode-extensions.asvetliakov.vscode-neovim
          vscode-extensions.redhat.vscode-yaml
          vscode-extensions.jnoortheen.nix-ide
        ];

        userSettings = {
          "extensions.experimental.affinity" = {
            "asvetliakov.vscode-neovim" = 1;
          };
          "telemetry.feedback.enabled" = false;
          "terminal.external.linuxExec" = "kitty";
          "workbench.iconTheme" = "material-icon-theme";
          "files.autoSave" = "afterDelay";
          "workbench.preferredDarkColorTheme" = "Dark Modern";
          "workbench.preferredLightColorTheme" = "Light Modern";
          "workbench.tips.enabled" = false;
          "editor.fontFamily" = "'JetBrains Mono', monospace";
          "workbench.colorTheme" = "Dark Modern";
          "terminal.integrated.initialHint" = false;
          "terminal.integrated.fontFamily" = "'MesloLGS Nerd Font Mono', monospace";
          "diffEditor.ignoreTrimWhitespace" = false;
          "git.allowForcePush" = true;
          "git.confirmSync" = false;
          "redhat.telemetry.enabled" = false;
        };
      };
    };
  };
}
