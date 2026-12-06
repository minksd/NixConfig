{
  inputs,
  ...
}:
{
  flake.modules.nixos.gui-system = {pkgs, ...}: {
    imports = with inputs.self.modules.nixos; [
      base-system
      programs-gui
      desktop-plasma
      flatpak
      ime
    ];
    xdg = {
      portal = {
        enable = true;
        xdgOpenUsePortal = true;
        wlr.enable = true;
        extraPortals = builtins.attrValues {
          inherit (pkgs)
            xdg-desktop-portal
            xdg-desktop-portal-gnome
            xdg-desktop-portal-gtk
            xdg-desktop-portal-wlr
          ;

        };
      };
    };
  };
  flake.modules.homeManager.gui-system = {pkgs, ...}: {
    imports = with inputs.self.modules.homeManager; [
      base-system
      programs-gui
      fonts
    ];

    home.packages = with pkgs; [
      bitwarden-desktop
    ];
  };
}
