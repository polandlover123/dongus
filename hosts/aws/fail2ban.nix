{
  services.fail2ban = {
    enable = true;
    maxretry = 3;
    ignoreIP = ["192.168.0.0/16" "2001:DB8::42"];
    bantime = "168h";
    banaction = "nftables-multiport";
    bantime-increment = {
      enable = true;
      formula = "ban.Time * math.exp(float(ban.Count+1)*banFactor)/math.exp(1*banFactor)";
      maxtime = "168h";
      overalljails = true;
    };
    jails = {
      nginx-noagent = {
        enabled = true;
        settings = {
          port = "http,https";
          filter = "nginx-noagent";
          maxretry = 1;
        };
      };
    };
  };
}
