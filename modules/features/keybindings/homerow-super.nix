{ config, ... }: {
  flake.nixosModules.homerow-super =
    { ... }:
    {
      imports = [ config.flake.nixosModules.kanata ];
      my.kanata.remaps.d = "(tap-hold-release-keys 200 200 d lmeta ())";
      my.kanata.remaps.k = "(tap-hold-release-keys 200 200 k rmeta ())";
    };
}
