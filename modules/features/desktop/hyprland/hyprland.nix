{ self, ... }: {
  flake.wrappers.hyprland = { wlib, ... }: {
    imports = [ wlib.wrapperModules.hyprland ];

    configFile = ./hyprland.lua;
  };

  flake.nixosModules.hyprland =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      hyprland = base.wrap (config.my.hyprland.modules);
    in
    {

      options.my.hyprland.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };

      config = {
        programs.uwsm.enable = true;
        programs.hyprland = {
          enable = true;
          package = hyprland;
          withUWSM = true;
        };
      };
    };
}
