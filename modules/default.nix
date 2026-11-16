{lib, inputs, config, ...}: {
  imports = [
    ./virtualisation.nix
    ./security.nix
    ./tailscale.nix
    ./nix.nix
    ./sshd.nix
  ];
  services.logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
  environment.defaultPackages = lib.mkForce [];
  users.users = {
    root = {
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILZA1WBapDRL0gwvukGZeuoYQ6YzqP8ULJFT8FnPWAjo"
      ];
      initialHashedPassword = "$6$/v0uc1DMO39mYcx4$tNqcJEhEpC/DQ0HR2LiXO1aTUPwaQGoX4rJysMB/4Kk9M7hmzlyOgZ6F8XgKqjobsyz7y08/bwmj39Yhpbtxt1";
    };
    admin = {
      isNormalUser = true;
      extraGroups = ["wheel"];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILZA1WBapDRL0gwvukGZeuoYQ6YzqP8ULJFT8FnPWAjo"
      ];
      initialHashedPassword = "$6$/v0uc1DMO39mYcx4$tNqcJEhEpC/DQ0HR2LiXO1aTUPwaQGoX4rJysMB/4Kk9M7hmzlyOgZ6F8XgKqjobsyz7y08/bwmj39Yhpbtxt1";
    };
  };
}
