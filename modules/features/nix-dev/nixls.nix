{ self, ... }: {
  flake.nixosModules.nixls = { ... }: {
    my.helix.modules = [
      self.modules.helix.nixls
    ];
  };

  flake.modules.helix.nixls = { pkgs, ... }: {
    runtimePkgs = [
      pkgs.nil
      pkgs.nixd
    ];
  };
}
