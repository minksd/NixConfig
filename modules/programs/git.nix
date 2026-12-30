{
  inputs,
  ...
}: {
  flake.modules.nixos.git = {pkgs, lib, ...}: {
    nixpkgs.overlays = [
      (final: prev: {
        git-credential-oauth = prev.git-credential-oauth.overrideAttrs (_: rec {
          version = (lib.warn "check git-credential-oauth" "0.19.0");
          src = pkgs.fetchFromGitHub {
            owner = "hickford";
            repo = "git-credential-oauth";
            rev = "v${version}";
            hash = "sha256-t4M9QCE6wOG2WaynoZptDIXTaI5JI0Cl61BUp9C3Pw0=";
          };
        });
      })
    ];
    environment.systemPackages = builtins.attrValues {
      inherit (pkgs)
        git
        gh
        git-credential-manager
        git-credential-oauth
        ;
    };
    programs.git = {
      enable = true;
      config = [
        {
          credential.helper = "cache --timeout 21600";
        }
        {
          credential = {
            helper = "manager";
            credentialStore = "cache";
          };
        }
        {
          credential.helper = "oauth";
        }
        {
          push = {
            autoSetupRemote = true;
          };
        }
      ];
    };
  };
  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "Daniel Minks";
          email = "danielminks1230@gmail.com";
        };

      };
      #Because the default changed from openpgp to null and I don't use this setting.
      signing.format = null;
    };
  };
}
