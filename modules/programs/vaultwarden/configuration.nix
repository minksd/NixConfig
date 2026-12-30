{
  inputs,
  ...
}:
{
  flake.modules.nixos.vaultwarden = {
    imports = with inputs.self.modules.nixos; [
      nginx
    ];
    services = {
      vaultwarden = {
        enable = true;
        configureNginx = true;

        config = {
          SIGNUPS_ALLOWED = false;
        };

      };
    };
    networking.firewall.allowedTCPPorts = [ 443 ];
  };
}
