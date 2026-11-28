let
  laptop = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILZA1WBapDRL0gwvukGZeuoYQ6YzqP8ULJFT8FnPWAjo";

  users = [laptop];
  dongus = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGHAoqa1WmnaSDzNoTk5NO/l82g2wbOtDOXlrQdJrBNY";
  aws = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIL3ZkUgmzKouR0danDyKPLFUMsR2Ad7jYMn6q+mGUY6l";
  systems = [dongus aws];
in {
  "grafana.age".publicKeys = users ++ systems;
  "password.age".publicKeys = users ++ systems;
  "jwt.age".publicKeys = users ++ systems;
}
