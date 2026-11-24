{
  flake.modules.nixos.base = { lib, config, ... }: {
    options.backupUsers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Users whose home directories are backed up.";
    };
  };
}
