{lib, ...}: {
  imports = [
    ./virtualisation.nix
    ./tailscale.nix
    ./nix.nix
    ./sshd.nix
    ./security.nix
  ];
  services.logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
  environment.defaultPackages = lib.mkForce [];
  users.users = {
    root = {
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILZA1WBapDRL0gwvukGZeuoYQ6YzqP8ULJFT8FnPWAjo"
      ];
    };
    admin = {
      isNormalUser = true;
      extraGroups = ["wheel"];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILZA1WBapDRL0gwvukGZeuoYQ6YzqP8ULJFT8FnPWAjo"
      ];
    };
    root.initialPassword = "1";
  };
}
