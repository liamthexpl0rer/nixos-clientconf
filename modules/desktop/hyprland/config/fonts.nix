{
  flake.modules.nixos.hyprland = { pkgs, ... }: {
    fonts.fontDir.enable = true;
    fonts.enableDefaultPackages = true;
    fonts.packages = with pkgs; [
      nerd-fonts.meslo-lg
      jetbrains-mono
    ];
  };
}
