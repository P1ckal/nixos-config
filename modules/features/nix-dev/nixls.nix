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
    languages.language-server.nil = {
      command = "nil";
      config.nil.nix.flake.autoArchive = true;
    };
  };
}
