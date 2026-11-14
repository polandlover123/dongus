{
  services.caddy = {
    enable = true;
    virtualHosts."tail2b5cd3.ts.net".extraConfig = ''
      tls internal
      reverse_proxy 127.0.0.1:8096
    '';
  };
  systemd.tmpfiles.rules = [
    "d /var/lib/jellyfin        0750 1500 1500 -"
    "d /var/lib/jellyfin/config 0750 1500 1500 -"
    "d /var/lib/jellyfin/cache  0750 1500 1500 -"
  ];
  virtualisation.oci-containers = {
    containers.jellyfin = {
      image = "docker.io/jellyfin/jellyfin:latest";
      ports = ["127.0.0.1:8096:8096"];
      volumes = [
        "/srv/media:/media:ro"
        "/var/lib/jellyfin/cache:/cache"
        "/var/lib/jellyfin/config:/config"
      ];
      environment.TZ = "America/Denver";
      user = "1500:1500";
      extraOptions = [
        "--cap-drop=ALL"
        "--security-opt=no-new-privileges"
        "--read-only"
        "--no-healthcheck"
        # "--tmpfs=/tmp"
        "--device=/dev/dri:/dev/dri"
        # "--network=host"
      ];
    };
  };
  services = {
    # jellyfin = {
    #   enable = true;
    #   openFirewall = true;
    # };
    # radarr = {
    #   enable = true;
    #   openFirewall = true;
    # };
    # immich = {
    #   enable = true;
    #   openFirewall = true;
    #   host = "0.0.0.0";
    #   mediaLocation = "/var/lib/immich";
    #   accelerationDevices = null;
    # };
  };
  networking.firewall.allowedTCPPorts = [443];
  # users.users.immich.extraGroups = ["video" "render"];
}
