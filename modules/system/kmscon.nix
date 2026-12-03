{ ... }: {
  flake.nixosModules.kmscon = { pkgs, ... }: {
    services.kmscon = {
      enable = true;
      hwRender = true;

      config = {
        font-size = 16;
      };
    };
  };
}
