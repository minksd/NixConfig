{
  inputs,
  lib,
  ...
}:
{
  flake.modules.nixos.erudite = {
    imports =
      with inputs.self.modules.nixos;
      [
        minksd-erudite
        gui-system

        #Test new systemd implementation
        systemd-kernel-dependant
      ];
    nixpkgs.hostPlatform = { system = "x86_64-linux"; };
    system.stateVersion = "27.05";
    networking.hostName = "erudite";

    nix.settings = {
#      cores = 4;
#      max-jobs = 3;
    };
  };
  flake.modules.homeManager.erudite = let
    stateVersion = "24.05";
  in {
    home = {inherit stateVersion;};
  };
}
