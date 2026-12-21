{ self, ... }: {
  flake.wrappers.hyfetch =
    {
      lib,
      wlib,
      pkgs,
      ...
    }:
    {
      imports = [ wlib.wrapperModules.hyfetch ];

      runtimePkgs = [ pkgs.fastfetch ];

      settings = lib.mapAttrs (_: lib.mkDefault) {
        preset = "demigirl";
        mode = "rgb";
        auto_detect_light_dark = false;
        light_dark = "dark";
        lightness = 0.56;
        color_align.mode = "horizontal";
        backend = "fastfetch";
        args = "--disable-linewrap";
        distro = "nixos";
        pride_month_disable = false;
      };
    };

  flake.modules.fish.hyfetch = { ... }: {
    shellAliases.fetch = "hyfetch";
  };

  flake.nixosModules.hyfetch =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.hyfetch;
      hyfetch = base.wrap (config.my.hyfetch.modules);
    in
    {
      options.my.hyfetch.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };

      config = {
        environment.systemPackages = [ hyfetch ];
        my.fish.modules = [ self.modules.fish.hyfetch ];
      };

    };
}
