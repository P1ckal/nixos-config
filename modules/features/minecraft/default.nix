{ self, ... }: {
  # Home side
  flake.modules.homeManager.minecraft = {
    imports = with self.modules.homeManager; [
      prismlauncher
      waywall
      lunarclient
    ];
  };

  flake.modules.umbriel.minecraft = { ... }: {
    settings.window_rule = [
      # match against both to account for all* cases
      {
        match = {
          title = "Minecraft";
        };
        background_render = true;
      }
    ];
  };

  # System side
  flake.nixosModules.minecraft = {
    imports = with self.nixosModules; [ lunarclient ];
    home-manager.sharedModules = [ self.modules.homeManager.minecraft ];
    my.umbriel.modules = [ self.modules.umbriel.minecraft ];
  };
}
