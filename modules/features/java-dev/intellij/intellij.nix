{ ... }: {
  flake.modules.homeManager.intellij =
    {
      lib,
      pkgs,
      ...
    }:
    let
      intellij = pkgs.intellij-idea;
    in
    {
      launcher.entries."IntelliJ Idea" = lib.getExe intellij;

      home.packages = [ intellij ];
    };
}
