{ config, ... }: {
  flake.nixosModules.homerow-shift =
    { ... }:
    {
      imports = [ config.flake.nixosModules.kanata ];
      my.kanata.remaps.f = "(tap-hold-release-keys 200 200 f lshift ())";
      my.kanata.remaps.j = "(tap-hold-release-keys 200 200 j rshift ())";
    };
}
