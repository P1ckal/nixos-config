{ self, ... }: {
  flake.wrappers.helix =
    {
      wlib,
      ...
    }:
    let
      darker = "#292929";
      selection = "#37232D";
      selectionFG = "#F2AAC7";
    in
    {
      imports = [ wlib.wrapperModules.helix ];
      settings = {
        theme = "carbonfox-extra";
        editor = {
          soft-wrap = {
            enable = true;
            wrap-indicator = "";
          };

          auto-format = true;

          cursor-shape = {
            insert = "bar";
            normal = "block";
            select = "underline";
          };

          inline-diagnostics = {
            cursor-line = "hint";
            other-lines = "error";
          };
        };

        keys = {
          normal = {
            "w" = "move_next_sub_word_start";
            "e" = "move_next_sub_word_end";
            "b" = "move_prev_sub_word_start";

            "X" = "extend_line_above";
            "A-x" = "extend_to_line_bounds";

            "C-j" = "page_down";
            "C-k" = "page_up";

            "c" = "change_selection_noyank";
            "A-c" = "change_selection";
          };
          select = {
            "w" = "extend_next_sub_word_start";
            "e" = "extend_next_sub_word_end";
            "b" = "extend_prev_sub_word_start";

            "X" = "extend_line_above";
            "A-x" = "extend_to_line_bounds";

            "C-j" = "page_down";
            "C-k" = "page_up";

            "c" = "change_selection_noyank";
            "A-c" = "change_selection";
          };
        };
      };

      themes.carbonfox-extra = {
        inherits = "carbonfox";

        "ui.virtual.jump-label" = {
          fg = selectionFG;
          modifiers = [
            "bold"
            "underlined"
          ];
        };

        "ui.selection" = {
          bg = selection;
        };
        "ui.selection.primary" = {
          bg = selection;
          fg = selectionFG;
          modifiers = [ "underlined" ];
        };

        "palette" = {
          darker = darker;
        };
      };
    };

  flake.modules.fish.helix = { lib, ... }: {
    configFile.content = lib.mkAfter ''
      set -gx EDITOR hx
    '';
  };

  flake.nixosModules.helix =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.helix;
      helix = base.wrap (config.my.helix.modules);
    in
    {
      options.my.helix.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };

      config = {
        environment.systemPackages = [ helix ];
        my.fish.modules = [ self.modules.fish.helix ];
        home-manager.sharedModules = [ self.modules.homeManager.helix ];
      };

    };

  flake.modules.homeManager.helix = { ... }: {
    home.sessionVariables.EDITOR = "hx";
  };
}
