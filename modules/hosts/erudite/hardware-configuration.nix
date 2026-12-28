{
inputs,
...
}:
{
flake.modules.nixos.erudite = {pkgs, lib, ...}: {
boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usbhid" "sd_mod" ];
boot.initrd.kernelModules = [ ];
boot.kernelModules = [ "kvm-intel" ];
boot.extraModulePackages = [ ];

fileSystems."/" =
{ device = "/dev/disk/by-uuid/162b05d4-4a9b-47fb-a253-1378ded41620";
fsType = "ext4";
};

fileSystems."/boot" =
{ device = "/dev/disk/by-uuid/3C92-1CFC";
fsType = "vfat";
options = [ "fmask=0077" "dmask=0077" ];
};

swapDevices =
[ { device = "/dev/disk/by-uuid/92232df5-ba5a-4d49-9bdb-8da692fb2f1b"; }
];

hardware.cpu.intel.updateMicrocode = true;
};
}
