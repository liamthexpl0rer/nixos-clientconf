{
  flake.modules.nixos.virt-manager = {
    users.groups.libvirtd.members = [ "jlk" ];
    programs.virt-manager.enable = true;

    virtualisation = {
      libvirtd.enable = true;
      spiceUSBRedirection.enable = true;
    };
  };
}
