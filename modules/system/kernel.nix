{ inputs, ... }:
{
  # Basic default, imported through the `system` collection
  flake.nixosModules.kernel =
    { lib, pkgs, ... }:
    {
      boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    };

  # Opt-in per host
  flake.nixosModules.cachyos-kernel =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      options.my.kernel.cachyosVariant = lib.mkOption {
        type = lib.types.str;
        default = "linuxPackages-cachyos-latest";
        description = "Attribute name under pkgs.cachyosKernels.";
      };

      config = {
        nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];

        # binary cache for kernel
        nix.settings = {
          extra-substituters = [ "https://cache.lantian.pub/lantian" ];
          extra-trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];
        };

        boot.kernelPackages = pkgs.cachyosKernels.${config.my.kernel.cachyosVariant};
      };
    };
}
