{
  services.openssh = {
    enable = true;
    allowSFTP = false;
    settings = {
      PasswordAuthentication = false;
      PermitEmptyPasswords = false;
      PermitRootLogin = "prohibit-password";
    };
  };
}
