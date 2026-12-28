{
  inputs,
  withSystem,
  ...
}:
{
  flake.nixosConfigurations.minksdHome = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.self.modules.nixos.minksdHome
    ];
  };
  flake.homeConfigurations.minksdHome = inputs.home-manager.lib.homeManagerConfiguration {
    modules = with inputs.self.modules.homeManager; [
      minksdHome
    ];
    pkgs = withSystem "x86_64-linux" ({pkgs, ...}:
      pkgs
    );
  };
}
