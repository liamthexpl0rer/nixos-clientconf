{
  flake.modules.nixos.vpn = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ ivpn-ui ];
    services.ivpn.enable = true;
  };
}
