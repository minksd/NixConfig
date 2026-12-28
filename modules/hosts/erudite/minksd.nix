{
  inputs,
  withSystem,
  ...
}:
{
  flake.homeConfigurations."minksd@erudite" = inputs.home-manager.lib.homeManagerConfiguration {
    modules = with inputs.self.modules.homeManager; [
      minksd-erudite
    ];
    pkgs = withSystem "x86_64-linux" ({pkgs, ...}: 
      pkgs
    );
  };
  
  flake.modules.nixos.minksd-erudite = {
    imports = with inputs.self.modules.nixos; [
      minksd
    ];
    home-manager.users.minksd = {
      imports = with inputs.self.modules.homeManager; [
        minksd-erudite
      ];
    };
  };
  
  flake.modules.homeManager.minksd-erudite = {
    imports = with inputs.self.modules.homeManager; [
      minksd
      erudite
      gui-system
      emacs-development
    ];
  };
}
