{
  inputs,
  ...
}: {
  flake.modules.homeManager.emacs-development-c-mode = {pkgs,...}: {
    lspModeHooks = "(c-mode . lsp)";
    home.packages = with pkgs; [
      clang-tools
    ];
  };
}
