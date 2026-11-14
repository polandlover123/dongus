{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.nix-minecraft.nixosModules.minecraft-servers];
  nixpkgs.overlays = [inputs.nix-minecraft.overlay];
  services.minecraft-servers = {
    enable = false;
    eula = true;
    openFirewall = true;
    servers.paper = {
      enable = true;
      jvmOpts = "-Xmx4G -Xms2G";
      package = pkgs.paperServers.paper-26_2;
      serverProperties = {
        online-mode = false;
        max-players = 2;
        motd = "homelab server";
        allow-cheats = true;
        enable-rcon = true;
        "rcon.password" = "1";
      };
      # symlinks = {
      #   mods = pkgs.linkFarmFromDrvs "mods" (builtins.attrValues {
      #     VoxelDash = builtins.fetchurl {url = ""; sha256 = "";};
      #   });
      # };
      operators = {
        polandlover123 = {
          "uuid" = "a169ab15-0eb3-4ced-af9f-523144d85ebc";
        };
      };
    };
  };
}
