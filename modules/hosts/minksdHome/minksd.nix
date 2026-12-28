{
  inputs,
  ...
}:
{
  flake.modules.homeManager.minksd-minksdHome = {
    imports = with inputs.self.modules.homeManager; [
      gui-system
      emacs-development-all
    ];
  };
}
