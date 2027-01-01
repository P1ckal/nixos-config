{ self, ... }: {
  flake.nixosModules.arduino-ls = { ... }: {
    my.helix.modules = [
      self.modules.helix.arduino-ls
    ];
  };

  flake.modules.helix.arduino-ls =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      runtimePkgs = with pkgs; [
        arduino-language-server
      ];

      # Borrow C++'s tree-sitter queries for the arduino language
      constructFiles = lib.listToAttrs (
        map
          (
            q:
            lib.nameValuePair "arduino_${q}" {
              relPath = "${config.binName}-config/helix/runtime/queries/arduino/${q}.scm";
              content = "; inherits: cpp\n";
            }
          )
          [
            "highlights"
            "indents"
            "injections"
            "textobjects"
          ]
      );

      languages = lib.mkAfter {
        language-server.arduino-ls = {

          command = "arduino-language-server";
          args = [
            "-clangd"
            "${pkgs.llvmPackages.clang-unwrapped}/bin/clangd"
            "-cli"
            "${lib.getExe pkgs.arduino-cli}"
          ];
        };
        language = [
          {
            name = "arduino";
            scope = "source.ino";
            # globs are matched first so arduino takes priority over cpp
            file-types = [ { glob = "*.ino"; } ];
            roots = [
              "sketch.yaml"
            ];
            # most of these are just to make it the same as cpp
            comment-token = "//";
            block-comment-tokens = {
              start = "/*";
              end = "*/";
            };
            indent = {
              tab-width = 2;
              unit = "  ";
            };
            grammar = "cpp";
            language-servers = [ "arduino-ls" ];
          }
        ];
      };
    };
}
