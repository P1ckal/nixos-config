{ ... }:
{
  flake.modules.homeManager.unity = { lib, pkgs, ... }: {
    launcher.entries."UnityHub" = lib.getExe' pkgs.unityhub "unityhub";
    home.packages = [ pkgs.unityhub ];
  };
}
