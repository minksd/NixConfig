{
  ...
}: {
  flake.modules.nixos.systemd-kernel-dependant = {config, ...}: {
    systemd.package = config.boot.kernelPackages.systemd;
  };
}
