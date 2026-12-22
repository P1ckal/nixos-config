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
      # Install modules
      hostConfiguration
      hostDisk
      system
      nix-gc
      laptop
      home-manager
      shell
      desktop
      niri
      umbriel
      tofi
      zen-browser
      discord
      minecraft
      steam
      java-dev
      nix-dev
      game-design
      python-dev
      tailscale

      # Config modules
      cachyos-kernel
      catppuccin-pink-cursor
      modtap-capslock
      hm1-super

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

        my.fish.modules = [
          {
            shellAliases.rebuild = "sudo nixos-rebuild switch --flake ~/nixos#framework13pro $argv";
          }
        ];
      }
    ];

  };
}
