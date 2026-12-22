{ self, ... }: {
  # Home side
  flake.modules.homeManager.minecraft = {
    imports = with self.modules.homeManager; [
      prismlauncher
      waywall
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
      {
        match = {
          app_id = "Minecraft";
        };
        background_render = true;
      }
    ];
  };

  # System side
  flake.nixosModules.minecraft = {
    home-manager.sharedModules = [ self.modules.homeManager.minecraft ];
    my.umbriel.modules = [ self.modules.umbriel.minecraft ];
  };
}
