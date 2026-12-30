{
  inputs,
  lib,
  ...
}:
{
  flake.modules.nixos.minksdHome = {
    imports =
      with inputs.self.modules.nixos;
      [
        minksdHome-minksd
        minksdHome-ddns
        gui-system

        i2pd
        cheapino
        probe-rs

        #Test new systemd implementation
        systemd-kernel-dependant
      ];
    nixpkgs.hostPlatform = { system = "x86_64-linux"; };
    system.stateVersion = "24.04";
    networking.hostName = "minksdHome";

    nix.settings = {
      cores = 4;
      max-jobs = 3;
    };
  };
  flake.modules.homeManager.minksdHome = let
    stateVersion = "24.05";
  in {
    home = {inherit stateVersion;};
  };
}
