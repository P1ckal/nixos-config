{ self, ... }: {
  perSystem =
    {
      self',
      inputs',
      pkgs,
      lib,
      ...
    }:
    {
      packages.shell-wrapper = self'.packages.fish.wrap (
        (with self.modules.fish; [
          starship
          zoxide
          direnv
          lazygit
          helix
        ])
        ++ [
          ({ pkgs, lib, ... }: {
            prefixVar = [
              [
                "PATH"
                ":"
                (lib.makeBinPath (
                  (with self'.packages; [
                    helix
                    btop
                    lazygit
                    hyfetch
                  ])
                  ++ (with pkgs; [
                    zoxide
                    direnv
                    ripgrep
                    fd
                    fzf
                  ])
                ))
              ]
            ];
          })
        ]
      );

      packages.terminal = self'.packages.kitty.wrap [
        ({ lib, ... }: {
          settings.shell = lib.getExe self'.packages.shell-wrapper;
        })
      ];
      packages.terminal-gl = pkgs.writeShellScriptBin "terminal" ''
        exec ${lib.getExe inputs'.nixGL.packages.nixGLDefault} ${lib.getExe self'.packages.terminal} "$@"
      '';

      packages.default = self'.packages.terminal;
    };
}
