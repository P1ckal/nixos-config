{ ... }: {
  flake.nixosModules.kanata =
    { config, lib, ... }:
    let
      cfg = config.my.kanata;
    in
    {
      key = "my:kanata";

      options.my.kanata = {
        # key name -> kanata action
        remaps = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = { };
        };
        devices = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
        };
      };

      config = lib.mkIf (cfg.remaps != { }) {
        services.kanata = {
          enable = true;
          keyboards.default = {
            inherit (cfg) devices;
            extraDefCfg = "process-unmapped-keys yes";
            # attrNames and attrValues are both sorted by name,
            # so defsrc and deflayer stay aligned.
            config = ''
              (defsrc ${lib.concatStringsSep " " (lib.attrNames cfg.remaps)})
              (deflayer base ${lib.concatStringsSep " " (lib.attrValues cfg.remaps)})
            '';
          };
        };
      };
    };
}
