{
  description = "fluharty";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
    nix-minecraft.url = "github:infinidoge/nix-minecraft";
    deploy-rs.url = "github:serokell/deploy-rs";
  };
  outputs = {
    self,
    disko,
    nixpkgs,
    deploy-rs,
    ...
  } @ inputs: {
    deploy.nodes = {
      dongus1 = {
        hostname = "dongus";
        profiles.system = {
          sshUser = "root";
          user = "root";
          path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.dongus;
        };
      };
      dongus2 = {
        hostname = "dongus2";
        profiles.system = {
          sshUser = "root";
          user = "root";
          path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.dongus2;
        };
      };
      aws = {
        hostname = "18.117.229.124";
        profiles.system = {
          sshUser = "root";
          user = "root";
          path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.aws;
        };
      };
    };
    checks = builtins.mapAttrs (system: deployLib: deployLib.deployChecks self.deploy) deploy-rs.lib;
    nixosConfigurations = {
      dongus = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit self inputs;};
        modules = [
          ./hosts/dongus
          disko.nixosModules.disko
        ];
      };
      dongus2 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit self inputs;};
        modules = [
          ./hosts/dongus2
          disko.nixosModules.disko
        ];
      };
      aws = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit self inputs;};
        modules = [
          ./hosts/aws
        ];
      };
    };
    formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
  };
}
