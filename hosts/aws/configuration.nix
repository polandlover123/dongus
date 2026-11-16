{
  config,
  pkgs,
  modulesPath,
  ...
}: {
  imports = [
    # Include the results of the hardware scan.
    "${modulesPath}/virtualisation/amazon-image.nix"
  ];
  networking.hostName = "aws";
  system.stateVersion = "25.05"; # Did you read the comment?
}
