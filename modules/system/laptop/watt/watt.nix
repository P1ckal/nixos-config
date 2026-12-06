{ ... }: {
  flake.nixosModules.watt = { ... }: {
    services.watt = {
      enable = true;
    };

    services.tlp.enable = false;
  };
}
