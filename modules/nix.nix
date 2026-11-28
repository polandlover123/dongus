{
  lib,
  inputs,
  ...
}: {
  nixpkgs = {
    hostPlatform = "x86_64-linux";
    config.allowUnfree = true;
  };
  nix = {
    registry = lib.mapAttrs (_: v: {flake = v;}) inputs;
    nixPath = ["nixpkgs=${inputs.nixpkgs}"];
    settings = {
      auto-optimise-store = true;
      builders-use-substitutes = true;
      experimental-features = ["nix-command" "flakes"];
      flake-registry = "/etc/nix/registry.json";
      keep-going = true;
      warn-dirty = false;
      trusted-users = ["root" "@wheel"];
    };
  };
}
