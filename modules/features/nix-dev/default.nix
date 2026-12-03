{ self, ... }: {
  flake.nixosModules.nix-dev = {
    imports = with self.nixosModules; [ nixls ];
  };
}
