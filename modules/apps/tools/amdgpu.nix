{
  flake.modules.nixos.amdgpu = {
    services.lact.enable = true;
    hardware.amdgpu.overdrive.enable = true;
  };
}
