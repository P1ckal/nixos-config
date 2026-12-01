{ self, ... }: {
  flake.wrappers.ruff =
    {
      config,
      lib,
      wlib,
      pkgs,
      ...
    }:
    let
      toml = pkgs.formats.toml { };
    in
    {
      imports = [ wlib.modules.default ];

      options.settings = lib.mkOption {
        type = toml.type;
        default = { };
        description = "Ruff configuration";
      };

      config = {
        package = pkgs.ruff;

        settings = lib.mapAttrs (_: lib.mkDefault) {

        };

        flags."--config" = toml.generate "ruff-config.yml" config.settings;
      };

    };

  flake.nixosModules.ruff =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.ruff;
      ruff = base.wrap (config.my.ruff.modules);
    in
    {
      options.my.ruff.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };

      config = {
        environment.systemPackages = [ ruff ];
      };
    };
}
