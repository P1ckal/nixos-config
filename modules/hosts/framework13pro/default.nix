{
  # Import self and universal inputs (different to inputs')
  self,
  inputs,
  ...
}:
{
  # Define nixosConfiguration with hostname "host"
  flake.nixosConfigurations.framework13pro = inputs.nixpkgs.lib.nixosSystem {
    # Define modules to import
    modules = with self.nixosModules; [
      # Base
      hostConfiguration
      hostDisk
      system
      nix-gc
      laptop
      home-manager

      # Home
      shell
      desktop
      niri
      umbriel
      mango
      tofi
      zen-browser
      discord
      minecraft
      steam

      # Development
      arduino-dev
      java-dev
      nix-dev
      game-design
      python-dev
      tailscale

      # Config modules
      cachyos-kernel
      catppuccin-pink-cursor
      modtap-capslock

      {
        my.kernel.cachyosVariant = "linuxPackages-cachyos-bore-lto-x86_64-v3";

        theme.name = "pixel-purple";

        my.niri.modules = [
          {
            settings.outputs."eDP-1" = {
              mode = "2880x1920@120";
              scale = 1.5;
              variable-refresh-rate = _: { };
            };
          }
        ];
        my.umbriel.modules = [
          {
            settings.output."eDP-1" = {
              mode = "2880x1920@120";
              scale = 1.5;
              vrr = "always";
            };
          }
          {
            # function key print lives on
            settings.keybinds = {
              "F11" = "spawn noctalia msg screenshot-region --no-save-to-file";
              "Ctrl+F11" = "spawn noctalia msg screenshot-fullscreen --no-save-to-file";
              "Alt+F11" = "spawn noctalia msg screenshot-annotate --no-save-to-file";
              "Mod+F11" = "spawn noctalia msg plugin noctalia/screen_recorder:service all toggle";
            };
          }
          # scale pip to 16x9
          ({ lib, ... }: {
            settings.window_rule = lib.mkAfter [
              {
                match = {
                  app_id = "zen-beta$";
                  title = "^Picture-in-Picture$";
                };
                default_floating_size = {
                  width = 0.33;
                  height = 0.28;
                };
              }
            ];
          })
        ];

        my.mango.modules = [
          {
            # 15% of the 1920x1280 logical screen
            keybinds.bind = {
              "SUPER,minus" = "resizewin,-288,+0";
              "SUPER,equal" = "resizewin,+288,+0";
              "SUPER+SHIFT,minus" = "resizewin,+0,-192";
              "SUPER+SHIFT,equal" = "resizewin,+0,+192";
            };
          }
          {
            settings.monitor_rule = [
              "name:^eDP-1$,width:2880,height:1920,refresh:120,scale:1.5,vrr:1"
            ];
          }
          {
            # function key print lives on
            keybinds.bind = {
              "NONE,F11" = "spawn,noctalia msg screenshot-region --no-save-to-file";
              "CTRL,F11" = "spawn,noctalia msg screenshot-fullscreen --no-save-to-file";
              "ALT,F11" = "spawn,noctalia msg screenshot-annotate --no-save-to-file";
              "SUPER,F11" = "spawn,noctalia msg plugin noctalia/screen_recorder:service all toggle";
            };
          }
          # scale pip to 16x9
          ({ lib, ... }: {
            settings.window_rule = lib.mkAfter [
              # offsets repeated so the new size is what gets placed in the corner
              "width:0.33,height:0.28,offset_x:100,offset_y:100,app_id:zen-beta$,title:^Picture-in-Picture$"
            ];
          })
        ];

        my.fish.modules = [
          {
            shellAliases.rebuild = "sudo nixos-rebuild switch --flake ~/nixos#framework13pro $argv";
          }
        ];
      }
    ];

  };
}
