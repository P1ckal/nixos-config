{ config, ... }: {
  flake.nixosModules.homerow-alt =
    { ... }:
    {
      imports = [ config.flake.nixosModules.kanata ];
      my.kanata.remaps.s = "(tap-hold-release-keys 200 200 s lalt ())";
      my.kanata.remaps.l = "(tap-hold-release-keys 200 200 l ralt ())";
    };
}
