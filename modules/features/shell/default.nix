{ self, ... }: {
  # Home side
  flake.modules.homeManager.shell = {
    imports = with self.modules.homeManager; [
      ripgrep
    ];
  };

  # System side
  flake.nixosModules.shell = {
    imports = with self.nixosModules; [
      btop
      helix
      devenv
      direnv
      fish
      hyfetch
      lazygit
      starship
      yazi
      zip
      zoxide
    ];
    home-manager.sharedModules = [ self.modules.homeManager.shell ];
  };
}
