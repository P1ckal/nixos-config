{ ... }: {
  flake.nixosModules.kmscon = { ... }: {
    services.kmscon = {
      enable = true;

      config = {
        font-size = 16;
        hwaccel = true;
      };
    };
  };
}
