{ pkgs, ... }:

{
  services.nextcloud = {
    enable = true;
    # We will later change this to something like:
    #hostName = "nextcloud.mikes-homelab.com";
    hostName = "nextcloud.local";

    # Need to manually increment with every major upgrade
    package = pkgs.nextcloud32;

    # Let NixOS install and configure Redis caching automatically
    configureRedis = true;

    # Increase the maximum file upload size to avoid problems uploading videos
    maxUploadSize = "16G";

    config = {
      dbtype = "sqlite";
      adminpassFile = "/etc/nextcloud-admin-pass";
    };
  };
  
  networking.firewall.allowedTCPPorts = [
    80
    #443  # Needed for HTTPS
  ];

  # Needed for HTTPS
  #services.nginx = {
  #  enable = true;
  #  virtualHosts = {
  #    "nextcloud.mikes-homelab.com" = {
  #      acmeRoot = null;
  #      enableACME = true;
  #      forceSSL = true;
  #    };
  #  };
  #};
}
