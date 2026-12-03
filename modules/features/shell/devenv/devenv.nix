# modules/shell/devenv/devenv.nix
{ ... }: {
  flake.nixosModules.devenv = { ... }: {
    programs.devenv = {
      enable = true;
    };
  };
}
