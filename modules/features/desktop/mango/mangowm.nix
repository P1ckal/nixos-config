{ self, inputs, ... }:
{
  flake.wrappers.mango =
    {
      config,
      pkgs,
      wlib,
      lib,
      ...
    }:
    let
      c = config.theme.colors;
      # mango wants 0xRRGGBBAA, not "#rrggbb"
      hex = color: alpha: "0x${lib.removePrefix "#" color}${alpha}";
      # null removes a bind
      render =
        binds:
        lib.mapAttrsToList (key: action: "${key},${action}") (lib.filterAttrs (_: v: v != null) binds);
    in
    {
      imports = [
        wlib.wrapperModules.mangowc
        self.modules.generic.theme
        {
          # binds keyed by "MODS,key" so hosts can override them one at a time
          options.keybinds = lib.genAttrs [ "bind" "bindl" "bindn" ] (
            _:
            lib.mkOption {
              type = lib.types.attrsOf (lib.types.nullOr lib.types.str);
              default = { };
            }
          );
        }
      ];

      # The flake package reports version "nightly", which the wrapper reads as
      # older than 0.18 and then writes the old key names. Keep this >= 0.18.
      package = inputs.mango.packages.${pkgs.stdenv.hostPlatform.system}.mango.overrideAttrs (old: {
        version = "0.19.19";
        __intentionallyOverridingVersion = true;
        # let resizewin animate tiled and scroller windows
        postPatch = (old.postPatch or "") + ''
          substituteInPlace src/dispatch/bind.c \
            --replace-fail "config.animations = 0;" ";"
        '';
      });
      # adds mangoReloadConfig.service, which NixOS reloads when the config changes
      hotReload.enable = true;

      keybinds = lib.mapAttrsRecursive (_: lib.mkDefault) {
        bind = {
          "SUPER,Return" = "spawn,kitty";
          "SUPER,Delete" = "spawn,noctalia msg session lock";

          "SUPER,Q" = "killclient";

          # Move around
          "SUPER,Up" = "focus_window_or_workspace,up";
          "SUPER,K" = "focus_window_or_workspace,up";
          "SUPER,Down" = "focus_window_or_workspace,down";
          "SUPER,J" = "focus_window_or_workspace,down";
          "SUPER,Left" = "focusdir,left";
          "SUPER,H" = "focusdir,left";
          "SUPER,Right" = "focusdir,right";
          "SUPER,L" = "focusdir,right";

          # Move stuff around
          "SUPER+SHIFT,Up" = "move_client,up";
          "SUPER+SHIFT,K" = "move_client,up";
          "SUPER+SHIFT,Down" = "move_client,down";
          "SUPER+SHIFT,J" = "move_client,down";
          "SUPER+SHIFT,Left" = "move_client,left";
          "SUPER+SHIFT,H" = "move_client,left";
          "SUPER+SHIFT,Right" = "move_client,right";
          "SUPER+SHIFT,L" = "move_client,right";

          "SUPER+SHIFT+ALT,Up" = "tagtoleft,0";
          "SUPER+SHIFT+ALT,Down" = "tagtoright,0";

          "SUPER+ALT,Up" = "viewtoleft,0";
          "SUPER+ALT,Down" = "viewtoright,0";
          "SUPER+ALT,Left" = "focusdir,left";
          "SUPER+ALT,Right" = "focusdir,right";

          "SUPER+CTRL,Left" = "focusmon,left";
          "SUPER+CTRL,Down" = "focusmon,down";
          "SUPER+CTRL,Up" = "focusmon,up";
          "SUPER+CTRL,Right" = "focusmon,right";

          "SUPER+SHIFT+CTRL,Left" = "tagmon,left";
          "SUPER+SHIFT+CTRL,Down" = "tagmon,down";
          "SUPER+SHIFT+CTRL,Up" = "tagmon,up";
          "SUPER+SHIFT+CTRL,Right" = "tagmon,right";

          "SUPER,comma" = "scroller_stack,left";
          "SUPER,period" = "scroller_stack,right";

          "SUPER,F" = "togglefullscreen";
          "SUPER+SHIFT,F" = "togglemaximizescreen";

          # window sizing (pixels)
          "SUPER,minus" = "resizewin,-200,+0";
          "SUPER,equal" = "resizewin,+200,+0";
          "SUPER+SHIFT,minus" = "resizewin,+0,-150";
          "SUPER+SHIFT,equal" = "resizewin,+0,+150";
          "SUPER,0" = "set_proportion,0.5";

          "SUPER+SHIFT,space" = "togglefloating";
          "SUPER,space" = "focusstack,next";

          # tabs (mango groups)
          "SUPER,Tab" = "groupjoin,left";
          "SUPER+SHIFT,Tab" = "groupleave";
          "SUPER+CTRL,Tab" = "groupfocus,next";

          # layouts and scratchpads
          "SUPER+SHIFT,BackSpace" = "switch_layout";
          "SUPER,1" = "toggle_special_tag";
          "SUPER+SHIFT,1" = "tag_special_tag";
          "SUPER,2" = "toggle_scratchpad";
          "SUPER+SHIFT,2" = "minimized";
          "SUPER+CTRL,2" = "restore_minimized";

          # screenshots
          "NONE,Print" = "spawn,noctalia msg screenshot-region --no-save-to-file";
          "CTRL,Print" = "spawn,noctalia msg screenshot-fullscreen --no-save-to-file";
          "ALT,Print" = "spawn,noctalia msg screenshot-annotate --no-save-to-file";
          "SUPER,Print" = "spawn,noctalia msg plugin noctalia/screen_recorder:service all toggle";

          "SUPER+SHIFT,E" = "quit";
          "CTRL+ALT,Delete" = "quit";
          "SUPER+SHIFT,Delete" = "sleep_toggle_monitor,.*";
        };

        # no key repeat
        bindn = {
          "SUPER,grave" = "spawn,launcher";
          "SUPER,Escape" = "toggleworkspaceoverview,occupied";
          "SUPER+ALT,Escape" = "toggleoverview";
        };

        # also work while locked
        bindl = {
          "NONE,XF86AudioRaiseVolume" = "spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
          "NONE,XF86AudioLowerVolume" = "spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          "NONE,XF86AudioMute" = "spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          "NONE,XF86AudioMicMute" = "spawn,wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
          "NONE,XF86AudioPlay" = "spawn,noctalia msg media toggle";
          "NONE,XF86AudioPrev" = "spawn,noctalia msg media previous";
          "NONE,XF86AudioNext" = "spawn,noctalia msg media next";
          "NONE,XF86MonBrightnessUp" = "spawn,noctalia msg brightness-up";
          "NONE,XF86MonBrightnessDown" = "spawn,noctalia msg brightness-down";
        };
      };

      # lists stay at normal priority so host modules append to them
      settings = lib.mapAttrsRecursive (_: v: if lib.isList v then v else lib.mkDefault v) {
        # the reload service only gets reloaded while it is running
        exec_once = [ "systemctl --user start mangoReloadConfig.service" ];

        # input
        xkb_rules_layout = "us";
        numlock_on = 1;
        tap_to_click = 1;
        trackpad_natural_scrolling = 1;
        trackpad_disable_while_typing = 0;
        warp_cursor = 1;
        sloppy_focus = 1;
        # closest to max-scroll-amount "0%": don't focus partly off-screen windows
        edge_scroller_pointer_focus = 0;

        # layout
        gap_inner_horizontal = 4;
        gap_inner_vertical = 4;
        gap_outer_horizontal = 4;
        gap_outer_vertical = 4;

        scroller_structs = 0;
        scroller_focus_center = 0;
        scroller_prefer_center = 0;
        scroller_prefer_overspread = 0;
        scroller_ignore_proportion_single = 1; # lets a lone window be resized
        scroller_default_proportion = 0.5;
        scroller_proportion_preset = "0.33333,0.5,0.66667,1.0";
        circle_layout = "scroller,dwindle";

        # later rules win, so the wildcard goes first
        tag_rule = [
          "id:*,layout_name:scroller"
          "id:0,layout_name:dwindle" # special tag, used as scratchpad 1
          "id:2,layout_name:dwindle"
        ];

        # appearance
        border_px = 2;
        border_radius = 8;

        shadows = 1;
        shadow_only_floating = 0;
        shadows_size = 5;
        shadows_blur = 30;
        shadows_position_x = 0;
        shadows_position_y = 5;
        shadows_color = hex c.mShadow "70";

        animations = 1;
        animation_duration_move = 250;
        tag_animation_direction = 0; # vertical, like niri workspaces
        enable_hotarea = 0;

        # colors
        root_color = hex c.mSurface "ff";
        focus_color = hex c.mPrimary "ff";
        border_color = hex c.mSurface "ff";
        urgent_color = hex c.mError "ff";
        maximized_screen_color = hex c.mPrimary "ff";
        scratchpad_color = hex c.mSecondary "ff";
        drop_color = hex c.mPrimary "80";
        split_color = hex c.mPrimary "ff";

        group_bar_decorate_bg_color = hex c.mOutline "ff";
        group_bar_decorate_fg_color = hex c.mSurface "ff";
        group_bar_decorate_focus_bg_color = hex c.mPrimary "ff";
        group_bar_decorate_focus_fg_color = hex c.mOnError "ff";
        group_bar_decorate_border_color = hex c.mSurface "ff";

        tab_bar_decorate_bg_color = hex c.mSurfaceVariant "ff";
        tab_bar_decorate_fg_color = hex c.mOnSurfaceVariant "ff";
        tab_bar_decorate_focus_bg_color = hex c.mPrimary "ff";
        tab_bar_decorate_focus_fg_color = hex c.mOnError "ff";
        tab_bar_decorate_border_color = hex c.mSurface "ff";

        # binds
        bind = render config.keybinds.bind;
        bindn = render config.keybinds.bindn;
        bindl = render config.keybinds.bindl;

        # Mouse-related movements
        mousebind = [
          "SUPER,btn_left,moveresize,curmove"
          "SUPER,btn_right,moveresize,curresize"
        ];

        axisbind = [
          "SUPER,DOWN,focusdir,right"
          "SUPER,UP,focusdir,left"
          "SUPER+SHIFT,DOWN,move_client,right"
          "SUPER+SHIFT,UP,move_client,left"
          "SUPER+ALT,UP,focus_window_or_workspace,up"
          "SUPER+ALT,DOWN,focus_window_or_workspace,down"
          "SUPER+ALT+SHIFT,UP,move_client,up"
          "SUPER+ALT+SHIFT,DOWN,move_client,down"
        ];

        # niri's built-in touchpad gestures
        gesturebind = [
          "NONE,left,3,focusdir,right"
          "NONE,right,3,focusdir,left"
          "NONE,up,3,viewtoright_have_client,0"
          "NONE,down,3,viewtoleft_have_client,0"
          "NONE,up,4,enterworkspaceoverview,occupied"
          "NONE,down,4,leaveworkspaceoverview"
        ];

        window_rule = [
          "is_floating:1,is_open_silent:1,width:640,height:360,offset_x:100,offset_y:100,no_border:1,no_radius:1,no_shadow:1,app_id:zen-beta$,title:^Picture-in-Picture$"
        ];
      };
    };

  flake.nixosModules.mango =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.mango;
      mango = base.wrap ([ { theme.name = config.theme.name; } ] ++ config.my.mango.modules);
    in
    {
      imports = [ inputs.mango.nixosModules.mango ];

      options.my.mango.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };

      config = {
        programs.mango = {
          enable = true;
          package = mango;
        };

        # registers mango-session.target and mangoReloadConfig.service
        systemd.packages = [ mango ];
        # upstream's portal config points Secret at gnome-keyring
        services.gnome.gnome-keyring.enable = lib.mkDefault true;
        # mango doesn't inherit the agent socket from the systemd user environment
        environment.extraInit = lib.mkIf config.services.gnome.gcr-ssh-agent.enable ''
          if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
            export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
          fi
        '';
      };
    };
}
