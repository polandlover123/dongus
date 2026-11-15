{
  # only system user can access dir
  users = {
    groups.media.gid = 1500;
    users.media = {
      isSystemUser = true;
      uid = 1500;
      group = "media";
    };
  };
  services.nfs.server.enable = true;
  services.nfs.server.exports = ''
    /srv/media    10.0.0.0/24(rw,sync,no_subtree_check)
  '';
  systemd.tmpfiles.rules = [
    "d /srv/media 0775 media media -"
  ];
  networking.firewall.allowedTCPPorts = [ 2049 ];
}
