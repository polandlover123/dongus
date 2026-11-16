{
  services.openssh = {
    enable = true;
    allowSFTP = false;
    openFirewall = false;
    settings = {
      PasswordAuthentication = false;
      PermitEmptyPasswords = false;
      PermitRootLogin = "prohibit-password";
    };
  };
  networking.firewall = {
    enable = true;
  };
}
