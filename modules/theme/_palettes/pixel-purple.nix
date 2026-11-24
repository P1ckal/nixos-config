# modules/theme/_palettes/pixel-purple.nix
#
# Exported from noctalia's "pixel-purple-wallpaper" (soft scheme).
# See catppuccin.nix next to this file for the token cheat sheet.
{
  wallpaper = ./wallpapers/pixel_purple_wallpaper.png;
  dark = {
    mPrimary = "#a888c4";
    mOnPrimary = "#1f1b22";
    mSecondary = "#bb77b8";
    mOnSecondary = "#1f1b22";
    mTertiary = "#bb7796";
    mOnTertiary = "#1f1b22";
    mError = "#fd4663";
    mOnError = "#1f1b22";
    mSurface = "#1f1a23";
    mOnSurface = "#f2f2f3";
    mSurfaceVariant = "#342b3b";
    mOnSurfaceVariant = "#b3afb6";
    mOutline = "#6f627a";
    mShadow = "#1f1a23";
    mHover = "#bb7796";
    mOnHover = "#1f1b22";
    terminal = {
      normal = {
        black = "#292130";
        red = "#fd4663";
        green = "#a888c4";
        yellow = "#bb77b8";
        blue = "#bb7796";
        magenta = "#c1aad5";
        cyan = "#d4aad3";
        white = "#f2f2f3";
      };
      bright = {
        black = "#6c6473";
        red = "#fd4663";
        green = "#a888c4";
        yellow = "#bb77b8";
        blue = "#bb7796";
        magenta = "#c1aad5";
        cyan = "#d4aad3";
        white = "#f2f2f3";
      };
      foreground = "#f2f2f3";
      background = "#1f1a23";
      cursor = "#f2f2f3";
      cursorText = "#1f1a23";
      selectionFg = "#b3afb6";
      selectionBg = "#292130";
    };
  };
  light = {
    mPrimary = "#422b55";
    mOnPrimary = "#faf9fa";
    mSecondary = "#4b2549";
    mOnSecondary = "#faf9fa";
    mTertiary = "#442232";
    mOnTertiary = "#faf9fa";
    mError = "#fd4663";
    mOnError = "#262526";
    mSurface = "#e6e1ea";
    mOnSurface = "#1a181b";
    mSurfaceVariant = "#dcd6e1";
    mOnSurfaceVariant = "#524e56";
    mOutline = "#867f8c";
    mShadow = "#ccc7d1";
    mHover = "#442232";
    mOnHover = "#faf9fa";
    terminal = {
      normal = {
        black = "#c8bdd1";
        red = "#cb003e";
        green = "#422b55";
        yellow = "#4b2549";
        blue = "#442232";
        magenta = "#4f3366";
        cyan = "#663364";
        white = "#1a181b";
      };
      bright = {
        black = "#897d92";
        red = "#cb003e";
        green = "#422b55";
        yellow = "#4b2549";
        blue = "#442232";
        magenta = "#4f3366";
        cyan = "#663364";
        white = "#1a181b";
      };
      foreground = "#1a181b";
      background = "#e6e1ea";
      cursor = "#1a181b";
      cursorText = "#e6e1ea";
      selectionFg = "#524e56";
      selectionBg = "#c8bdd1";
    };
  };
}
