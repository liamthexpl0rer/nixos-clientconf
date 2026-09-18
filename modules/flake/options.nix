{ lib, ... }:
{
  options.flake.meta = lib.mkOption {
    type = lib.types.submodule {
      freeformType = lib.types.lazyAttrsOf lib.types.anything;

      options.users = lib.mkOption {
        default = { };
        type = lib.types.attrsOf (
          lib.types.submodule {
            options.git = {
              email = lib.mkOption { type = lib.types.str; };
              username = lib.mkOption { type = lib.types.str; };
              signingkey = lib.mkOption {
                type = lib.types.nullOr lib.types.str;
                default = null;
              };
            };
          }
        );
      };
    };
    default = { };
  };
}
