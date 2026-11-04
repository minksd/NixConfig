{
  inputs,
  ...
}: {
  flake.modules.homeManager.ghostty = {pkgs, lib, config, ...}: {
    programs.ghostty = {
      enable = true;
      package = pkgs.ghostty;
      enableZshIntegration = true;
      systemd.enable = true;
      settings = {
        font-size = 10;
        font-family = [
          "Cascadia Code NF"
          "M+1Code Nerd Font Mono"
        ];
        font-style = "Regular";
        theme = "Japanesque";
      };
    };
  };
}
