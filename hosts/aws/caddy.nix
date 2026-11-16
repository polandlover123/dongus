{pkgs, config, ...}: {
  services.caddy = {
    enable = true;
    virtualHosts."watch.polandlover.xyz".extraConfig = ''
      reverse_proxy 100.112.160.29:8096
    '';
    virtualHosts."minecraft.polandlover.xyz".extraConfig = ''
      reverse_proxy 100.112.160.29:25565
    '';
  };
  networking.firewall.allowedTCPPorts = [ 80 443 ];
  networking.firewall.allowedUDPPorts = [ 80 443 ];
}
