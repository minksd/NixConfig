{
  inputs,
  ...
}:
{
  flake.nixosConfigurations.erudite = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.self.modules.nixos.erudite
    ];
  };
  flake.homeConfigurations.erudite = inputs.home-manager.lib.homeManagerConfiguration {
    imports = with inputs.self.modules.homeManager; [
      erudite
    ];
  };
}
