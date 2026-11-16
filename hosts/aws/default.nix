{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules
    ./caddy.nix
    ./fail2ban.nix
  ];
}
