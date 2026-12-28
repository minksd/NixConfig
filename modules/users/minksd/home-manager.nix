{
  inputs,
  ...
}:
{
  flake.modules.nixos.minksd = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];
    home-manager.users.minksd = inputs.self.modules.homeManager.minksd;
  };
}
