{ self, ... }: {
  flake.modules.homeManager.godot =
    {
      lib,
      pkgs,
      ...
    }:
    {
      launcher.entries."Godot" = lib.getExe pkgs.godot_4_7;

      home.packages = [ pkgs.godot_4_7 ];
      # xdg.configFile."godot" = {
      #   source = ./config;
      #   recursive = true;
      # };
    };

  flake.nixosModules.godot = { ... }: {
    home-manager.sharedModules = [ self.modules.homeManager.godot ];
    my.helix.modules = [
      self.modules.helix.godot

    ];
  };

  flake.modules.helix.godot = { pkgs, lib, ... }: {
    runtimePkgs = [
      pkgs.netcat
      pkgs.gdscript-formatter
    ];

    languages = lib.mkAfter {
      language-server.godot = {
        command = "nc";
        args = [
          "127.0.0.1"
          "6005"
        ];
      };
      language = [
        {
          name = "gdscript";
          language-servers = [ "godot" ];
          formatter = {
            command = "gdscript-formatter";
            # args = [];
          };
          auto-format = true;
        }
      ];
    };
  };
}
