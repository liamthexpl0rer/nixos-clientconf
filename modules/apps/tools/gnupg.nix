{
  flake.modules.nixos.gnupg = { pkgs, ... }: {
    services.udev.packages = with pkgs; [
      nitrokey-udev-rules 
    ];

    programs.gnupg.agent = {
      enable = true;
      pinentryPackage = with pkgs; pinentry-tty;
      enableSSHSupport = true;
    };

    programs.zsh.interactiveShellInit = ''
      unset SSH_AGENT_PID
      export SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket)"
    '';
  };
}