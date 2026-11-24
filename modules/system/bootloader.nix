{ ... }: {
  # Define flake part nixosModule "bootloader" and pass in pkgs
  flake.nixosModules.bootloader =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    let
      c = config.theme.colors;
      t = c.terminal;
      hex = color: builtins.substring 1 6 color;
      join = lib.concatStringsSep ";";
      ansi16 = [
        (hex t.background)
        (hex t.normal.red)
        (hex t.normal.green)
        (hex t.normal.yellow)
        (hex t.normal.blue)
        (hex t.normal.magenta)
        (hex t.normal.cyan)
        (hex t.foreground)
        (hex c.mSurfaceVariant)
        (hex t.bright.red)
        (hex t.bright.green)
        (hex t.bright.yellow)
        (hex t.bright.blue)
        (hex t.bright.magenta)
        (hex t.bright.cyan)
        (hex t.bright.white)
      ];
    in
    {
      # secure boot
      environment.systemPackages = with pkgs; [ sbctl ];
      # Normal nix code
      boot = {
        loader = {
          # Set bootloader timeout
          timeout = 2;
          efi = {
            # Enable efi var mutation
            canTouchEfiVariables = true;
          };
          # Enable limine
          limine = {
            enable = true;
            secureBoot.enable = true;

            style = {
              # wallpapers = [ config.theme.wallpaper ];
              wallpapers = [ ];
              backdrop = hex c.mSurfaceVariant;
              graphicalTerminal = {
                palette = join (lib.take 8 ansi16);
                brightPalette = join (lib.drop 8 ansi16);
                background = "FF${hex c.mSurfaceVariant}";
                foreground = hex t.normal.magenta;
                brightBackground = hex c.mSurfaceVariant;
                brightForeground = hex t.bright.magenta;
              };
              interface.brandingColor = t.normal.magenta;
            };
          };
        };

        # Set kernel to latest available version
        kernelPackages = pkgs.linuxPackages_latest;
      };
    };
}
