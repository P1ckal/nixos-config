{ inputs, ... }: {
  flake.nixosModules.nix-gc =
    { pkgs, ... }:
    let
      nix-sweep = inputs.nix-sweep.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      imports = [ inputs.nix-sweep.nixosModules.default ];

      environment.systemPackages = [ nix-sweep ];
      nix.gc.automatic = false;

      services.nix-sweep = {
        enable = true;
        interval = "Sun 03:00";
        removeOlder = "7d";
        keepMin = 5;
        gc = true;
      };
      systemd.timers.nix-sweep.timerConfig.Persistent = true;

      nix.settings.auto-optimise-store = true;
    };
}
