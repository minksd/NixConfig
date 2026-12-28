{
  inputs,
  withSystem,
  ...
}: {
  flake.homeConfigurations.minksd = inputs.home-manager.lib.homeManagerConfiguration {
    modules = with inputs.self.modules.homeManager; [
      minksd
      erudite
      gui-system
    ];
    pkgs = withSystem "x86_64-linux" ({pkgs, ...}: 
      pkgs
    );
  };

}
