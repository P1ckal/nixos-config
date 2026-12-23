{ self, inputs, ... }: {
  flake.wrappers.umbriel =
    {
      config,
      pkgs,
      wlib,
      ...
    }:
    let
      c = config.theme.colors;
      t = c.terminal;
    in
    {
      imports = [
        wlib.wrapperModules.umbriel
        self.modules.generic.theme
      ];
      package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;

      settings = {
        general = {
          show_cheatsheet = false;
        };

        input = {
          touchpad = {
            natural_scroll = true;
            disable_while_typing = false;
          };
          cursor = {
            follows_focus = true;
          };
          focus = {
            follows_mouse = "always";
            follows_mouse_max_scroll = 0.0;
          };
        };

        appearance = {
          border_width = 2;
          corner_radius = 8;
        };

        layout = {
          gap = 4;
          scrolling = {
            default_extent_fraction = 0.5;
          };
        };

        colors = {
          background = "${c.mSurfaceVariant}FF";
          text_primary = "${t.normal.white}FF";
          text_muted = "${c.mOnSurfaceVariant}FF";
          accent_primary = "${c.mPrimary}FF";
          accent_secondary = "${c.mSecondary}FF";
          warning = "${c.mSecondary}FF";
          error = "${c.mError}FF";
          insert_hint = "${c.mSecondary}FF";
          backdrop = "${c.mSurfaceVariant}FF";

          border = {
            focused = "${c.mPrimary}FF";
            unfocused = "${c.mSurfaceVariant}FF";
            outer = "${c.mSurface}FF";
          };
          overview = {
            background_tint = "${c.mSurface}88";
            badge = "${c.mPrimary}FF";
            workspace_background = "${c.mSurface}FF";
          };
          tab_bar = {
            background = "${c.mSurfaceVariant}FF";
            text = "${c.mOnSurfaceVariant}FF";
            active = "${c.mPrimary}FF";
            active_text = "${c.mOnError}FF";
            active_unfocused = "${c.mSurfaceVariant}FF";
            active_unfocused_text = "${t.foreground}FF";
            urgent = "${c.mError}FF";
            urgent_text = "${c.mOnError}FF";
          };
          title_bar = {
            background = "${c.mSurfaceVariant}FF";
            background_unfocused = "${c.mSurface}FF";
            text = "${t.foreground}FF";
            text_unfocused = "${c.mOnSurfaceVariant}FF";
            close = "${c.mError}FF";
            close_glyph = "${c.mOnError}FF";
            close_glyph_hover = "${c.mOnError}FF";
            maximize = "${c.mPrimary}FF";
            maximize_glyph = "${c.mOnError}FF";
            maximize_glyph_hover = "${c.mOnError}FF";
            minimize = "${c.mSecondary}FF";
            minimize_glyph = "${c.mOnError}FF";
            minimize_glyph_hover = "${c.mOnError}FF";
          };
        };
        window_rule = [
          {
            match = {
              app_id = "zen-beta$";
              title = "^Picture-in-Picture$";
            };
            default_floating = true;
            default_floating_size = {
              width = 0.33;
              height = 0.33;
            };
            default_position = {
              x = 0;
              y = 0;
              anchor = "bottom_right";
            };
            default_pinned = true;
            border_width = 0;
            corner_radius = 0;
            shadow = false;
          }
          {
            match = {
              is_scratchpad = true;
            };
            border_color_focused = "${c.mSecondary}FF";
            border_color_unfocused = "${c.mSurfaceVariant}";
          }
        ];

        workspace = [
          {
            index = 2;
            layout.mode = "dwindle";
          }
        ];

        keybinds = {
          "Mod+Shift+Backspace" = "workspace-set-layout toggle";

          "Mod+Return" = "spawn kitty";

          "Mod+Grave" = "spawn launcher";
          "Mod+Escape" = "overview-toggle";
          "Mod+Alt+Escape" = "overview-toggle spread";
          "Mod+Delete" = "spawn noctalia msg session lock";

          "Mod+Q" = "window-close";

          # window movement
          "Mod+Left" = "window-focus-left";
          "Mod+Down" = "window-focus-or-workspace-down";
          "Mod+Up" = "window-focus-or-workspace-up";
          "Mod+Right" = "window-focus-right";
          "Mod+H" = "window-focus-left";
          "Mod+J" = "window-focus-or-workspace-down";
          "Mod+K" = "window-focus-or-workspace-up";
          "Mod+L" = "window-focus-right";
          "Mod+Shift+Left" = "column-move-left";
          "Mod+Shift+Down" = "window-move-or-workspace-down";
          "Mod+Shift+Up" = "window-move-or-workspace-up";
          "Mod+Shift+Right" = "column-move-right";
          "Mod+Shift+H" = "column-move-left";
          "Mod+Shift+J" = "window-move-or-workspace-down";
          "Mod+Shift+K" = "window-move-or-workspace-up";
          "Mod+Shift+L" = "column-move-right";

          "Mod+Comma" = "window-consume-or-expel-left";
          "Mod+Period" = "window-consume-or-expel-right";

          # function keys
          "XF86AudioRaiseVolume" = {
            allow_when_locked = true;
            action = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
          };
          "XF86AudioLowerVolume" = {
            allow_when_locked = true;
            action = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          };
          "XF86AudioMute" = {
            allow_when_locked = true;
            action = "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          };
          "XF86AudioMicMute" = {
            allow_when_locked = true;
            action = "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
          };
          "XF86AudioPlay" = {
            allow_when_locked = true;
            action = "spawn noctalia msg media toggle";
          };
          "XF86AudioPrev" = {
            allow_when_locked = true;
            action = "spawn noctalia msg media previous";
          };
          "XF86AudioNext" = {
            allow_when_locked = true;
            action = "spawn noctalia msg media next";
          };

          "XF86MonBrightnessUp" = {
            allow_when_locked = true;
            action = "spawn noctalia msg brightness-up";
          };
          "XF86MonBrightnessDown" = {
            allow_when_locked = true;
            action = "spawn noctalia msg brightness-down";
          };

          "Print" = "spawn noctalia msg screenshot-region --no-save-to-file";
          "Ctrl+Print" = "spawn noctalia msg screenshot-fullscreen --no-save-to-file";
          "Alt+Print" = "spawn noctalia msg screenshot-annotate --no-save-to-file";
          "Mod+Print" = "spawn noctalia msg plugin noctalia/screen_recorder:service all toggle";

          # window sizing
          "Mod+F" = "window-toggle-fullscreen";
          "Mod+Shift+F" = "window-toggle-maximize-to-edges";

          "Mod+Minus" = "window-modify-primary-extent -0.15";
          "Mod+Equal" = "window-modify-primary-extent +0.15";
          "Mod+Shift+Minus" = "window-modify-secondary-extent -0.15";
          "Mod+Shift+Equal" = "window-modify-secondary-extent +0.15";
          "Mod+0" = "window-set-primary-extent 0.5";
          "Mod+Shift+0" = "window-set-secondary-extent 1.0";

          # scratchpads
          "Mod+Shift+1" = "window-toggle-scratchpad 1";
          "Mod+1" = "scratchpad-toggle 1";
          "Mod+Shift+2" = "window-toggle-scratchpad 2";
          "Mod+2" = "scratchpad-toggle 2";

          # floating windows
          "Mod+Space" = "window-focus-switch-floating";
          "Mod+Shift+Space" = "window-toggle-floating";

        };
        scratchpad = [
          {
            name = "1";
            layout = {
              mode = "dwindle";
            };
          }
          {
            name = "2";
            layout = {
              mode = "dwindle";
            };
          }
        ];
      };
    };

  flake.nixosModules.umbriel =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.umbriel;
      umbriel = base.wrap ([ { theme.name = config.theme.name; } ] ++ config.my.umbriel.modules);
    in
    {
      options.my.umbriel.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };

      config = {
        nix.settings = {
          extra-substituters = [ "https://noctalia.cachix.org" ];
          extra-trusted-public-keys = [
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          ];
        };

        programs.umbriel = {
          enable = true;
          package = umbriel;
        };
      };
    };
}
