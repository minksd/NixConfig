{
  inputs,
  ...
}:
{
  flake.modules.nixos.nginx = {
    services.nginx = {
      enable = true;

      virtualHosts = {
        "default-http" = {
          default = true;
          locations."/".return = "444";
          listen = [
            { addr = "0.0.0.0"; port = 80; ssl = false; }
            { addr = "[::0]";   port = 80; ssl = false; }
          ];
        };
        "default-https" = {
          default = true;
          rejectSSL = true;
          listen = [
            { addr = "0.0.0.0"; port = 443; ssl = true; }
            { addr = "[::0]";   port = 443; ssl = true; }
          ];
        };
      };
    };
  };
}
