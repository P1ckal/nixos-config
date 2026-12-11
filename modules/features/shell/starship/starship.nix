{ self, ... }:
let
  # the shared bit: takes whichever starship package you want to use
  mkFishModule = { lib, starship }: {
    # prefix so it gets priority
    runtimePkgs = [
      {
        data = starship;
        prefix = true;
      }
    ];

    configFile.content = lib.mkAfter ''
      if status is-interactive
        ${lib.getExe starship} init fish | source
      end
    '';
  };
in
{
  flake.wrappers.starship = { wlib, ... }: {
    imports = [ wlib.wrapperModules.starship ];

    preset = [ "bracketed-segments" ];
    settings = { };
  };

  flake.modules.fish.starship =
    { pkgs, lib, ... }:
    mkFishModule {
      inherit lib;
      starship = self.packages.${pkgs.stdenv.hostPlatform.system}.starship;
    };

  flake.nixosModules.starship =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.starship;
      starship = base.wrap (config.my.starship.modules);
    in
    {
      options.my.starship.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };
      config.my.fish.modules = [
        (mkFishModule { inherit lib starship; })
      ];
    };
}
