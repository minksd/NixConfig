{
  flake.modules.nixos.i2pd = {config, ...}: {
    containers.i2pd-container = {

      autoStart = true;
      config =
        { ... }:
        {
          services.i2pd = {
            enable = true;
            settings = let
              address = "127.0.0.1";
            in {
              address6 = address;
              ipv6 = true;
              http = {
                enabled = true;
                address = address;
                strictheaders = false;
              };
              socksproxy= {
                enabled = true;
                address = address;
              };
              httpproxy = {
                enabled = true;
                address = address;
              };
              i2cp.enabled = false;
              i2pcontrol.enabled = false;
            };
          };
          networking.firewall = {
            enable = true;
            allowedTCPPorts = [
              7070 # default web interface port
              4447 # default socks proxy port
              4444 # default http proxy port
            ];
          };
          system.stateVersion = config.system.stateVersion; # If you don't add a state version, nix will complain at every rebuild
        };
    };
  };
}
