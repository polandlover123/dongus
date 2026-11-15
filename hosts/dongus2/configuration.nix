{modulesPath, ...}: {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    (modulesPath + "/profiles/qemu-guest.nix")
    ./disk-config.nix
  ];

  networking.hostName = "dongus2";
  boot.loader.grub = {
    # no need to set devices, disko will add all devices that have a EF02 partition to the list already
    devices = ["nodev"];
    efiSupport = true;
    efiInstallAsRemovable = true;
  };
  fileSystems."/mnt/media" = {
    device = "10.0.0.224:/srv/media";
    fsType = "nfs";
    options = ["nfsvers=4.2" "x-systemd.automount" "noauto" "x-systemd.idle-timeout=600" "_netdev" "nofail"];
  };
  system.stateVersion = "24.05";
}
