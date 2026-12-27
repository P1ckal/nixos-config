{ ... }: {
  flake.nixosModules.git = { pkgs, lib, ... }: {
    services.gnome.gnome-keyring.enable = true;
    environment.systemPackages = [ pkgs.libsecret ];

    programs.git = {
      enable = true;
      package = pkgs.git.override { withLibsecret = true; };
      config = {
        core.pager = lib.getExe pkgs.delta;

        diff.algorithm = "histogram";

        init.defaultBranch = "main";

        merge.conflictstyle = "zdiff3";

        commit.verbose = "true";

        rerere.enabled = true;

        branch.sort = "-committerdate";

        pull.ff = "only";

        credential.helper = "libsecret";
      };
    };
  };
}
