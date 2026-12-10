{ ... }: {
  flake.nixosModules.catppuccin-pink-cursor =
    {
      pkgs,
      ...
    }:
    {
      my.cursor = {
        name = "catppuccin-macchiato-pink-cursors";
        package = pkgs.catppuccin-cursors.macchiatoPink;
        size = 24;
      };
    };
}
