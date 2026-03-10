{
  flake.modules.homeManager.packettracer = { pkgs, ... }: {
    home.packages = with pkgs; [
      ciscoPacketTracer9
    ];
  };
}
