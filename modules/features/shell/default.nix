{ self, ... }: {
  # Home side
  flake.modules.homeManager.shell = {
    imports = with self.modules.homeManager; [
      starship
      devenv
      hyfetch
      ripgrep
      git
      btop
    ];
  };

  # System side
  flake.nixosModules.shell = {
    imports = with self.nixosModules; [
      helix
      direnv
      fish
      starship
      lazygit
      git
      yazi
      zip
      zoxide
    ];
    home-manager.sharedModules = [ self.modules.homeManager.shell ];
  };
}
