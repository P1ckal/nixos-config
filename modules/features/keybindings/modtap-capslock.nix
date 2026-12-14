{ ... }: {
  flake.nixosModules.modtap-capslock = { ... }: {
    services.kanata = {
      enable = true;
      keyboards.default = {
        # Empty = auto-detect all keyboards. To pin one, use e.g.
        # devices = [ "/dev/input/by-id/usb-XXXX-event-kbd" ];
        devices = [ ];

        # Lets every key you don't list in defsrc pass through normally
        extraDefCfg = "process-unmapped-keys yes";

        config = ''
          (defsrc
            caps
          )

          (defalias
            ;; tap = esc, hold = left ctrl
            ;; args: tap-timeout hold-timeout tap-action hold-action early-tap-keys
            cap (tap-hold-release-keys 0 200 esc lctl ())
          )

          (deflayer base
            @cap
          )
        '';
      };
    };
  };
}
