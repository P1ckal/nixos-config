{ inputs, ... }: {
  flake.modules.homeManager.lunarclient =
    {
      pkgs,
      lib,
      ...
    }:
    {
      home.packages = [
        inputs.lunar-client.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      launcher.entries."Lunar Client" =
        lib.getExe
          inputs.lunar-client.packages.${pkgs.stdenv.hostPlatform.system}.default;
    };

  flake.nixosModules.lunarclient = { ... }: {
    environment.etc."libinput/local-overrides.quirks".text = ''
      [Disable Mouse Debounce]
      MatchUdevType=mouse
      ModelBouncingKeys=1
    '';
  };
}
