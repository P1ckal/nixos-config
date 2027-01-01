{ self, ... }: {
  flake.nixosModules.arduino-dev = { ... }: {
    imports = with self.nixosModules; [
      arduino-ide
      arduino-ls
    ];
  };
}
