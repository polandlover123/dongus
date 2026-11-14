{
  lib,
  inputs,
  ...
}: {
  nix = {
    # pin the registry to avoid downloading and evaling a new nixpkgs version every time
    registry = lib.mapAttrs (_: v: {flake = v;}) inputs;

    # set the path for channels compat
    nixPath = ["nixpkgs=${inputs.nixpkgs}"];
    settings = {
      builders-use-substitutes = true;
      experimental-features = ["nix-command" "flakes"];
      flake-registry = "/etc/nix/registry.json";
      keep-going = true;
      warn-dirty = false;
      trusted-users = ["root" "@wheel"];
    };
  };
}
