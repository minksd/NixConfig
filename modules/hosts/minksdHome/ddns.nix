{
  inputs,
  ...
}:
{
  flake.modules.nixos.minksdHome-ddns = {config, ...}: let
    credentialsFile = config.age.secrets.minksdHome-ddns.path;
  in {
    services.cloudflare-ddns = {
      inherit credentialsFile;
      enable = true;
      domains = [
        "home.minksd.us"
      ];
      proxied = "true";
    };
  };
}
