{ self, inputs, ... }:
{
  flake.wrappers.yazi =
    {
      config,
      wlib,
      ...
    }:
    let
      c = config.theme.colors;
      t = c.terminal;

      ok = inputs.nix-colorizer;

      # Blend two "#rrggbb" colors in oklch, amt = how much of b (0..1).
      # Needed since noctalia colors include some blending stuff that isn't in the basic theme.
      # Same as ok.hex.blend, except the hue comes from whichever color is more
      # saturated: plain hex.blend lerps the hue angle too, which swings the
      # hue wildly when mixing a purple surface with a red/pink accent, or an
      # accent with white (hue of white is arbitrary).
      mix =
        a: b: amt:
        let
          A = ok.hex.to.oklch a;
          B = ok.hex.to.oklch b;
        in
        ok.oklch.to.hex {
          L = (1.0 - amt) * A.L + amt * B.L;
          C = (1.0 - amt) * A.C + amt * B.C;
          h = if A.C >= B.C then A.h else B.h;
          a = 1.0;
        };

      tertiaryDim = mix c.mSurface c.mTertiary 0.3;
      tertiaryLight = mix c.mTertiary "#ffffff" 0.3;
      errorDim = mix c.mSurface c.mError 0.3;
      errorLight = mix c.mError "#ffffff" 0.25;
      permSep = mix c.mSurfaceVariant c.mOutline 0.33;

      # Powerline round caps (U+E0B6 / U+E0B4)
      capL = builtins.fromJSON ''"\ue0b6"'';
      capR = builtins.fromJSON ''"\ue0b4"'';
    in
    {
      imports = [
        wlib.wrapperModules.yazi
        self.modules.generic.theme
      ];

      settings = {
        theme = {
          mgr = {
            cwd.fg = c.mOnSurface;

            find_keyword = {
              fg = c.mError;
              bold = true;
              italic = true;
              underline = true;
            };
            find_position = {
              fg = c.mError;
              bold = true;
              italic = true;
            };

            marker_copied = {
              fg = tertiaryDim;
              bg = tertiaryDim;
            };
            marker_cut = {
              fg = tertiaryDim;
              bg = tertiaryDim;
            };
            marker_marked = {
              fg = c.mError;
              bg = c.mError;
            };
            marker_selected = {
              fg = c.mTertiary;
              bg = c.mTertiary;
            };

            count_copied = {
              fg = tertiaryLight;
              bg = tertiaryDim;
            };
            count_cut = {
              fg = tertiaryLight;
              bg = tertiaryDim;
            };
            count_selected = {
              fg = c.mOnPrimary;
              bg = c.mTertiary;
            };

            border_style.fg = c.mPrimary;
          };

          status = {
            overall.fg = c.mPrimary;
            sep_left = {
              open = capL;
              close = capR;
            };
            sep_right = {
              open = capL;
              close = capR;
            };

            progress_label.bold = true;
            progress_normal = {
              fg = c.mPrimary;
              bg = c.mSurface;
            };
            progress_error = {
              fg = c.mError;
              bg = c.mSurface;
            };

            perm_type.fg = c.mSecondary;
            perm_write.fg = c.mTertiary;
            perm_exec.fg = c.mError;
            perm_read.fg = tertiaryDim;
            perm_sep.fg = permSep;
          };

          mode = {
            normal_main = {
              bg = c.mPrimary;
              fg = c.mOnPrimary;
              bold = true;
            };
            normal_alt = {
              bg = c.mSurfaceVariant;
              fg = c.mOnSurfaceVariant;
            };

            select_main = {
              bg = c.mSecondary;
              fg = c.mOnPrimary;
              bold = true;
            };
            select_alt = {
              bg = c.mSurfaceVariant;
              fg = c.mOnSurfaceVariant;
            };

            unset_main = {
              bg = c.mTertiary;
              fg = c.mOnPrimary;
              bold = true;
            };
            unset_alt = {
              bg = c.mSurfaceVariant;
              fg = c.mOnSurfaceVariant;
            };
          };

          input = {
            border.fg = c.mPrimary;
            title = { };
            value.fg = c.mOnSurface;
            selected.reversed = true;
          };

          tabs = {
            active = {
              fg = c.mSurface;
              bg = c.mPrimary;
              bold = true;
            };
            inactive = {
              fg = c.mSecondary;
              bg = c.mSurface;
            };
            sep_inner = {
              open = "";
              close = "";
            };
          };

          cmp.border = {
            fg = c.mPrimary;
            bg = c.mOnPrimary;
          };

          tasks = {
            border.fg = c.mPrimary;
            title = { };
            hovered = {
              fg = tertiaryDim;
              underline = true;
            };
          };

          which = {
            cols = 3;
            mask.bg = c.mSurface;
            cand.fg = c.mPrimary;
            rest.fg = c.mOnPrimary;
            desc.fg = c.mOnSurface;
            separator = " ▶ ";
            separator_style.fg = c.mOnSurface;
          };

          spot = {
            border.fg = c.mPrimary;
            title.fg = c.mPrimary;
            tbl_col.fg = c.mOnSurface;
            tbl_cell = {
              fg = c.mOnSurface;
              bg = c.mSurface;
            };
          };

          help = {
            on.fg = c.mOnSurface;
            run.fg = c.mOnSurface;
            hovered = {
              reversed = true;
              bold = true;
            };
            footer = {
              fg = c.mOnPrimary;
              bg = c.mSecondary;
            };
          };

          notify = {
            title_info.fg = c.mTertiary;
            title_warn.fg = c.mPrimary;
            title_error.fg = c.mError;
          };

          filetype.rules = [
            {
              mime = "image/*";
              fg = t.normal.magenta;
            }
            {
              mime = "{audio,video}/*";
              fg = t.normal.cyan;
            }
            {
              mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
              fg = c.mSecondary;
            }
            {
              mime = "application/{pdf,doc,rtf}";
              fg = c.mTertiary;
            }
            {
              mime = "*";
              is = "orphan";
              fg = errorLight;
              bg = errorDim;
            }
            {
              mime = "application/*exec*";
              fg = c.mError;
            }
            {
              url = "*";
              fg = c.mOnSurface;
            }
            {
              url = "*/";
              fg = c.mPrimary;
            }
          ];
        };
      };
    };

  flake.modules.fish.yazi = { lib, ... }: {
    # this is where we put that y and Y functions that change the directory and all that other fancy stuff
    configFile.content = lib.mkAfter ''
      function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file="$tmp"
        if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
          builtin cd -- "$cwd"
        end
        rm -f -- "$tmp"
      end
    '';
  };

  flake.nixosModules.yazi =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      base = self.packages.${pkgs.stdenv.hostPlatform.system}.yazi;
      yazi = base.wrap (config.my.yazi.modules);
    in
    {
      options.my.yazi.modules = lib.mkOption {
        type = lib.types.listOf lib.types.deferredModule;
        default = [ ];
      };

      config = {
        programs.yazi = {
          enable = true;
          package = yazi;
        };
        my.fish.modules = [ self.modules.fish.yazi ];
      };
    };
}
