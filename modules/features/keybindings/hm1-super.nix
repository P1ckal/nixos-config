{ config, ... }: {
  flake.nixosModules.hm1-super =
    { ... }:
    {
      imports = [ config.flake.nixosModules.kanata ];
      my.kanata.remaps.c = "(tap-hold-release-timeout 0 300 c lmeta c)";
      my.kanata.remaps.n = "(tap-hold-release-timeout 0 300 n rmeta n)";
    };
}
