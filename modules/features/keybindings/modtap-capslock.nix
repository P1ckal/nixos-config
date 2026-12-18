{ config, ... }: {
  flake.nixosModules.modtap-capslock =
    { ... }:
    {
      imports = [ config.flake.nixosModules.kanata ];
      my.kanata.remaps.caps = "(tap-hold-release-keys 200 200 esc lctl ())";
    };
}
