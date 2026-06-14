{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    docker-compose
  ];
  virtualisation.docker.enable = true;
  users.users.mike.extraGroups = [ "docker" ];

  # Assign a static IP address so your devices can reliable contact your DNS server
  networking = {
    # Assign the static IP address to the correct interface, in my case ens18
    interfaces.ens18 = {
      ipv4.addresses = [{
        address = "10.0.0.2"; # Pick an available IP address on your network
        prefixLength = 24;
      }];
    };

    # Need to define a default gateway on static IPs
    defaultGateway = {
      address = "10.0.0.1";
      interface = "ens18";
    };

    # Need to also define a set of nameservers on static IPs
    nameservers = [
      "8.8.8.8" # Google DNS server
    ];
  };

  networking.firewall = {
    allowedTCPPorts = [
      53    # DNS requests over TCP
      5380  # Technitium webUI over HTTP
      #80   # Technitium webUI through nginx over HTTP
      #443  # Technitium webUI through nginx over HTTPS
    ];
    allowedUDPPorts = [
      53    # DNS requests over UDP
    ];
  };
}
