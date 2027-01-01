{ self, ... }: {
  flake.nixosModules.arduino-ide = { ... }: {
    home-manager.sharedModules = [ self.modules.homeManager.arduino-ide ];
    users.users.sevyn.extraGroups = [ "dialout" ];
  };

  flake.modules.homeManager.arduino-ide = { lib, pkgs, ... }: {
    launcher.entries."Arduino IDE" = lib.getExe pkgs.arduino-ide;

    home.packages = [
      pkgs.arduino-cli
    ];
  };
}
