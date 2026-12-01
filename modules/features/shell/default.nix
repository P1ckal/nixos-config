{ self, ... }: {
  # Home side
  flake.modules.homeManager.shell = {
    imports = with self.modules.homeManager; [
      devenv
      ripgrep
      git
    ];
  };

  # System side
  flake.nixosModules.shell = {
    imports = with self.nixosModules; [
      btop
      helix
      direnv
      fish
      hyfetch
      lazygit
      starship
      git
      yazi
      zip
      zoxide
    ];
    home-manager.sharedModules = [ self.modules.homeManager.shell ];
  };
}
