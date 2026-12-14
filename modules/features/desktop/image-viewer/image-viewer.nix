{ ... }: {
  flake.modules.homeManager.imv = { ... }: {
    programs.imv = {
      enable = true;
    };

    programs.mpv = {
      enable = true;
    };
  };
}
