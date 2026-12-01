{ inputs, ... }: {
  flake.nixosModules.nix-gc =
    { pkgs, ... }:
    let
      nix-sweep = inputs.nix-sweep.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      imports = [ inputs.nix-sweep.nixosModules.default ];

      environment.systemPackages = [ nix-sweep ];

      services.nix-sweep = {
        enable = true;
        interval = "Sun 03:00";
        removeOlder = "7d";
        keepMin = 5;
        gc = false;
      };
      systemd.timers.nix-sweep.timerConfig.Persistent = true;

      nix.gc = {
        automatic = true;
        dates = "Sun 3:30";
        persistent = true;
      };

      nix.optimise = {
        automatic = true;
        dates = [ "Sun 04:00" ];
        persistent = true;
      };

    };
}
