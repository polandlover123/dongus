{
  networking = {
    nftables.enable = true;
    firewall = {
      enable = true;
    };
  };

  security = {
    sudo.execWheelOnly = true;
    auditd.enable = true;
    audit = {
      enable = true;
      rules = [
        "-a exit,always -F arch=b64 -S execve"
      ];
    };
  };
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
      apache-nohome-iptables = {
        enabled = false;
        settings = {
          filter = "apache-nohome";
          action = ''iptables-multiport[name=HTTP, port="http,https"]'';
          logpath = "/var/log/httpd/error_log*";
          backend = "auto";
          findtime = 600;
          bantime = 600;
          maxretry = 3;
        };
      };
    };
  };
}
