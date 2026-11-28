{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules
    ./caddy.nix
    ./fail2ban.nix
    ./nginx.nix
  ];
  age.secrets = {
    jwt = {
      file = ../../secrets/jwt.age;
      owner = "authelia-main";
    };
  };
}
