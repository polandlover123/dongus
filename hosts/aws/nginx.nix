{
  services.nginx = {
    enable = true;
    streamConfig = ''
      server {
        listen 25565;
        proxy_pass 100.112.160.29:25565;
        proxy_timeout 10s;
        proxy_connect_timeout 5s;
      }
    '';
  };
  networking.firewall.allowedTCPPorts = [80 443 25565];
}
