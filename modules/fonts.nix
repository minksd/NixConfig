{
  ...
}: {
  flake.modules.homeManager.fonts = {pkgs, ...}: {
    home.packages = with pkgs; [
      cascadia-code
      ipaexfont
      nerd-fonts."m+"
    ];
    fonts.fontconfig = {
      enable = true;
      antialiasing = true;
      hinting = "full";
    };
  };
}
