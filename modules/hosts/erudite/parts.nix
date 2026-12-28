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
}
