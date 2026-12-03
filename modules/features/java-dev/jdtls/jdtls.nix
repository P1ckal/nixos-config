{ self, ... }: {
  flake.nixosModules.jdtls = { ... }: {
    my.helix.modules = [
      self.modules.helix.jdtls
    ];
  };

  flake.modules.helix.jdtls = { pkgs, ... }: {
    runtimePkgs = [
      pkgs.jdt-language-server
    ];
  };
}
