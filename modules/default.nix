{
  lib,
  pkgs,
  inputs,
  config,
  ...
}: {
  imports = [
    inputs.agenix.nixosModules.default
    ./virtualisation.nix
    ./security.nix
    ./tailscale.nix
    ./nix.nix
    ./sshd.nix
    ./secrets.nix
  ];
  services.logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
  environment = {
    defaultPackages = lib.mkForce [];
    systemPackages = [pkgs.tmux];
  };
  users.users = {
    root = {
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILZA1WBapDRL0gwvukGZeuoYQ6YzqP8ULJFT8FnPWAjo"
      ];
      hashedPasswordFile = config.age.secrets.password.path;
    };
    admin = {
      isNormalUser = true;
      extraGroups = ["wheel"];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILZA1WBapDRL0gwvukGZeuoYQ6YzqP8ULJFT8FnPWAjo"
      ];
      hashedPasswordFile = config.age.secrets.password.path;
    };
  };
}
