{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ./minecraft.nix
    ./media.nix
    ./nfs.nix
    ../../modules
    ./navidrome.nix
    ./analytics.nix
  ];
  age.secrets = {
    grafana = {
      file = ../../secrets/grafana.age;
      owner = "grafana";
      mode = "0400";
    };
  };
}
