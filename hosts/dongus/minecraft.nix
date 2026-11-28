{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.nix-minecraft.nixosModules.minecraft-servers];
  nixpkgs.overlays = [inputs.nix-minecraft.overlay];
  services.minecraft-servers = {
    enable = true;
    eula = true;
    openFirewall = true;
    servers.homelab = {
      enable = true;
      jvmOpts = "-Xmx4G -Xms2G";
      package = pkgs.fabricServers.fabric-26_1_2.override {
        jre_headless = pkgs.openjdk25_headless;
      };
      serverProperties = {
        max-players = 2;
        allow-cheats = true;
      };
      symlinks = {
        mods = pkgs.linkFarmFromDrvs "mods" (builtins.attrValues {
          fabric-api = pkgs.fetchurl {
            url = "https://cdn.modrinth.com/data/P7dR8mSH/versions/uLkEd5dr/fabric-api-0.155.2%2B26.1.2.jar";
            sha512 = "e07d2e525037e3ce2d6fa18ddc9d4970263a85fd0718fdbd41a1a42c93ec861307d0f5d1461f020ff941bdd5b981a82b5717ee2d6b5c400124bf0171fb21e998";
          };
          voxeldash = pkgs.fetchurl {
            url = "https://cdn.modrinth.com/data/PkDFalN3/versions/nVCvIPUL/voxeldash-fabric26-1.2.1.jar";
            sha512 = "3d4954283f4565d36cea88a76b3e97b0a7746f91f3e908e99e5724e1a4263c1604d80c6c5174fcabe10cb28567052c2d1235547c3f6b091f1af1e9b036f4c831";
          };
        });
      };
      operators = {
        polandlover123 = "a169ab15-0eb3-4ced-af9f-523144d85ebc";
      };
    };
  };
  networking.firewall.allowedTCPPorts = [25565];
}
