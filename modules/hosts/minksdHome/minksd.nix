{
  inputs,
  withSystem,
  ...
}:
{
  flake.homeConfigurations."minksd@minksdHome" = inputs.home-manager.lib.homeManagerConfiguration {
    modules = with inputs.self.modules.homeManager; [
      minksd-minksdHome
    ];
    pkgs = withSystem "x86_64-linux" ({pkgs, ...}: 
      pkgs
    );

  };

  flake.modules.nixos.minksd-minksdHome = {
    imports = with inputs.self.modules.nixos; [
      minksd
    ];
    home-manager.users.minksd = {
      imports = with inputs.self.modules.homeManager; [
        minksd-minksdHome
      ];
    };
  };

  flake.modules.homeManager.minksd-minksdHome = {
    imports = with inputs.self.modules.homeManager; [
      minksd
      minksdHome
      gui-system
      emacs-development-all
    ];
  };
}
