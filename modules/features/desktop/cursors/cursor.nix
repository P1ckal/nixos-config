{ ... }:
{
  flake.nixosModules.cursor =
    {
      lib,
      config,
      options,
      ...
    }:
    let
      cfg = config.my.cursor;
    in
    {
      options.my.cursor = {
        name = lib.mkOption {
          type = lib.types.str;
          default = "default";
        };
        size = lib.mkOption {
          type = lib.types.int;
          default = 24;
        };
        package = lib.mkOption {
          type = lib.types.nullOr lib.types.package;
          default = null;
        };
      };

      config = (
        lib.mkMerge [
          {
            environment.systemPackages = [ cfg.package ];
            environment.sessionVariables = {
              XCURSOR_THEME = cfg.name;
              XCURSOR_SIZE = toString cfg.size;
            };
          }

          {
            home-manager.sharedModules = [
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
            ];
          }

          (lib.optionalAttrs (lib.hasAttrByPath [ "my" "niri" "modules" ] options) {
            my.niri.modules = [
              {
                settings.cursor = {
                  xcursor-theme = cfg.name;
                  xcursor-size = cfg.size;
                };
              }
            ];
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
          (lib.optionalAttrs (lib.hasAttrByPath [ "my" "mango" "modules" ] options) {
            my.mango.modules = [
              {
                settings = {
                  cursor_theme = cfg.name;
                  cursor_size = cfg.size;
                };
              }
            ];
          })
        ]
      );
    };
}
