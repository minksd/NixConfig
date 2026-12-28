{
  inputs,
  self,
  config,
  ...
}:
{
  flake.modules.nixos.base-user = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];
    # Allows us to declaritively set password if false
    users.mutableUsers = false;

    users.groups.plugdev = {};

  };
}
