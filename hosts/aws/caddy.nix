{
  pkgs,
  config,
  ...
}: {
  services.caddy = {
    enable = true;
    virtualHosts = {
      "auth.polandlover.xyz".extraConfig = ''
        reverse_proxy 127.0.0.1:9091
      '';
      "watch.polandlover.xyz".extraConfig = ''
        reverse_proxy 100.112.160.29:8096
      '';
    };    
  };
  networking.firewall.allowedTCPPorts = [80 443];
  networking.firewall.allowedUDPPorts = [80 443];
}
