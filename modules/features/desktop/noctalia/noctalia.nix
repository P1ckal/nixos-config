{ self, inputs, ... }: {
  flake.wrappers.noctalia =
    {
      config,
      lib,
      wlib,
      pkgs,
      ...
    }:
    {
      imports = [
        wlib.wrapperModules.noctalia
        self.modules.generic.theme
      ];
      package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;

      colors = config.theme.palettes.${config.theme.name};

      settings = lib.mapAttrsRecursive (_: lib.mkDefault) {
        hooks.started = "kitty --start-as=hidden --listen-on=unix:@kitty";

        bar = {
          default = {
            auto_hide = true;
            reserve_space = false;
          };
        };

        theme = {
          source = "custom";
          # required naming convention for the wrapper
          custom_palette = "custom";
          mode = config.theme.mode;
        };

        wallpaper = {
          enabled = true;
          default.path = config.theme.wallpaper;
        };

        widget.clock.format = "%I:%M %p";

        calendar = {
          event_time_format = "%I:%M %p";
          event_date_format = "%A %e %b";
          enabled = true;
          account.personal_google.type = "google";
          account.personal_google.color = "primary";
        };

        lockscreen = {
          fingerprint = true;
          transition = [
            "honeycomb"
            "melt"
            "pixel"
            "stripes"
            "vortex"
          ];
          transition_duration = 1000;
        };

        notification = {
          history_retention_hours = "3";
        };

        plugins = {
          enabled = [ "noctalia/screen_recorder" ];
        };

        brightness.minimum_brightness = 0.01;

        location = {
          auto_locate = true;
        };

        weather = {
          enabled = true;
          unit = "imperial";
          effects = false;
        };

        shell = {
          show_location = false;
        };
      };
    };

  flake.modules.homeManager.noctalia =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.my.noctalia;
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia;
      noctalia = base.wrap { settings = cfg.settings; };
    in
    {
      options.my.noctalia.settings = lib.mkOption {
        type = (pkgs.formats.toml { }).type;
        default = { };
      };
      config = {
        nix.settings = {
          extra-substituters = [ "https://noctalia.cachix.org" ];
          extra-trusted-public-keys = [
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          ];
        };

        home.packages = [ noctalia ];

        # nabbed from noctalia's hm module
        systemd.user.services.noctalia = {
          Unit = {
            Description = "Noctalia - A lightweight Wayland shell and bar";
            Documentation = "https://docs.noctalia.dev/noctalia/";
            PartOf = [ config.wayland.systemd.target ];
            After = [ config.wayland.systemd.target ];
          };
          Service = {
            ExecStart = "${noctalia}/bin/noctalia";
            Restart = "on-failure";
          };
          Install.WantedBy = [ config.wayland.systemd.target ];
        };
      };
    };
}
