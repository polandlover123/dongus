{
  description = "fluharty";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
    nix-minecraft.url = "github:infinidoge/nix-minecraft";
    deploy-rs.url = "github:serokell/deploy-rs";
    agenix.url = "github:ryantm/agenix";
    nix-topology = {
      url = "github:oddlama/nix-topology";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = {
    self,
    disko,
    nixpkgs,
    deploy-rs,
    nix-topology,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    topology-pkgs = import nixpkgs {
      inherit system;
      overlays = [nix-topology.overlays.default];
    };
  in {
    deploy.nodes = {
      dongus1 = {
        hostname = "dongus";
        profiles.system = {
          sshUser = "root";
          user = "root";
          path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.dongus;
        };
      };
      # dongus2 = {
      #   hostname = "dongus2";
      #   profiles.system = {
      #     sshUser = "root";
      #     user = "root";
      #     path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.dongus2;
      #   };
      # };
      aws = {
        hostname = "aws";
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
        inherit system;
        specialArgs = {inherit self inputs;};
        modules = [
          ./hosts/dongus
          disko.nixosModules.disko
          nix-topology.nixosModules.default
        ];
      };
      dongus2 = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {inherit self inputs;};
        modules = [
          ./hosts/dongus2
          disko.nixosModules.disko
          nix-topology.nixosModules.default
        ];
      };
      aws = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {inherit self inputs;};
        modules = [
          ./hosts/aws
          nix-topology.nixosModules.default
        ];
      };
    };
    topology.${system} = import nix-topology {
      pkgs = topology-pkgs;
      modules = [
        ./topology.nix
        {nixosConfigurations = self.nixosConfigurations;}
      ];
    };

    formatter.${system} = nixpkgs.legacyPackages.${system}.alejandra;
  };
}
