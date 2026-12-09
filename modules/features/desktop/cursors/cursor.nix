{ ... }:
{
  flake.modules.homeManager.cursor =
    {
      lib,
      config,
      options,
      pkgs,
      ...
    }:
    let
      cfg = config.my.cursor;
    in
    {
      options.my.cursor = {
        name = lib.mkOption {
          type = lib.types.str;
          default = "catppuccin-macchiato-pink-cursors";
        };
        size = lib.mkOption {
          type = lib.types.int;
          default = 24;
        };
        package = lib.mkOption {
          type = lib.types.package;
          default = pkgs.catppuccin-cursors.macchiatoPink;
        };
      };

      config = (
        lib.mkMerge [
          {
            home.pointerCursor = {
              enable = true;
              name = cfg.name;
              size = cfg.size;
              package = cfg.package;
              hyprcursor.enable = true;
              gtk.enable = true;
              x11.enable = true;
            };
          }

          (lib.optionalAttrs (lib.hasAttrByPath [ "my" "niri" "modules" ] options) {
            my.niri.modules.settings.cursor = {
              xcursor-theme = cfg.name;
              xcursor-size = cfg.size;
            };
          })
          (lib.optionalAttrs (lib.hasAttrByPath [ "my" "umbriel" "modules" ] options) {
            my.umbriel.modules = [
              {
                settings.input.cursor = {
                  theme = cfg.name;
                  size = cfg.size;
                };
              }
            ];
          })
        ]
      );
    };
}
