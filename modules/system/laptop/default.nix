{ self, ... }: {
  flake.nixosModules.laptop =
    { ... }:
    let
      modules = with self.nixosModules; [
        watt
      ];
    in
    {
      imports = modules;
    };
}
