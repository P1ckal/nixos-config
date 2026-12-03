{ self, ... }: {
  # Home side
  flake.modules.homeManager.java-dev = {
    imports = with self.modules.homeManager; [
      intellij
    ];
  };

  # System side
  flake.nixosModules.java-dev = {
    imports = with self.nixosModules; [ jdtls ];
    home-manager.sharedModules = [ self.modules.homeManager.java-dev ];
  };
}
