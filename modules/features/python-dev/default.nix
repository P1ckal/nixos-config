{ self, ... }: {
  flake.modules.homeManager.python-dev = {
    imports = with self.modules.homeManager; [
      uv
      ty
    ];
    
  };

  flake.nixosModules.python-dev = {
    imports = with self.nixosModules; [
      uv
      ruff
    ];
    home-manager.sharedModules = [ self.modules.homeManager.python-dev ];
  };
}
