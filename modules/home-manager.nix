{
  inputs,
  ...
}:

{
  flake.modules.nixos.home-manager = {
    home-manager.backupFileExtension = ".hmbak";
  };
}
