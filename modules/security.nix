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
    };
  };
}
