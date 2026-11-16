{config, ...}: let
  inherit (config.lib.topology) mkInternet mkConnection;
in {
  networks.home = {
    name = "Home LAN";
    cidrv4 = "10.0.0.0/24";
  };
  networks.tailnet = {
    name = "Tailscale";
    cidrv4 = "100.0.0.0/10";
  };

  nodes.internet = mkInternet {
    connections = [
      (mkConnection "aws" "ens5")

    ];
  };
  nodes.dongus = {
    name = "dongus";
    hardware.info = "Laptop media server";
    interfaces.tailscale0 = {
      network = "tailnet";
      addresses = ["100.112.160.29"];
    };
    services.jellyfin = {
      name = "Jellyfin";
      info = "Podman container";
      details.listen.text = "100.112.160.29:8096";
    };
  };

  nodes.dongus2 = {
    name = "dongus2";
    hardware.info = "Second server, mounts /srv/media over NFS";
    services.nfs-server = {
      name = "NFS";
      info = "exports /srv/media";
      icon = "devices.drive-harddisk";
    };
    interfaces.tailscale0.network = "tailnet";
  };

  nodes.aws = {
    name = "aws";
    hardware.info = "AWS EC2 relay";
    interfaces.ens5 = {};
    interfaces.tailscale0 = {
      network = "tailnet";
      physicalConnections = [
        (mkConnection "dongus" "tailscale0")
        (mkConnection "dongus2" "tailscale0")
      ];
    };
    services.caddy.info = "watch.polandlover.xyz";
  };
}