{
  ...
}: {
  flake.homeManager.minksd.fonts = {pkgs, ...}: {
    home.packages = with pkgs; [
      cascadia-code
      ipaexfont
      nerdfonts."m+"
    ];
    fonts.fontconfig = {
      enable = true;
      antialiasing = true;
      hinting = true;
    };
  };
}
  
