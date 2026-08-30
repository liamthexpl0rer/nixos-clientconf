{
  flake.modules.nixos.base = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      fastfetch
      zsh-powerlevel10k
      nerd-fonts.meslo-lg
    ];
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      enableBashCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
      histSize = 10000;

      setOptions = [
        "AUTO_CD"
      ];

      shellInit = "fastfetch";

      shellAliases = {
        ll = "ls -l";
        update = "sudo nixos-rebuild switch";
      };

      promptInit = ''
        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
      '';

      ohMyZsh = {
        enable = true;
        plugins = [ "git" ];
      };
    };
    users.defaultUserShell = pkgs.zsh;
    system.userActivationScripts.zshrc = "touch .zshrc";
    environment.shells = with pkgs; [ zsh ];
  };
}
