# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./nextcloud.nix
    ];

  boot.loader.systemd-boot.enable = true;

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Toronto";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mike = {
    isNormalUser = true;
    home = "/home/mike";
    description = "Default mike account";
    extraGroups = [ "wheel" ];
    shell = pkgs.bash;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMQj2HNoFiJr/0mgK2JejsTu1B5vuzOu0OLDrKP7QeSy mike"
    ];
  };

  # Add our private key to the root user so we can push NixOS config files
  users.users.root = {
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMQj2HNoFiJr/0mgK2JejsTu1B5vuzOu0OLDrKP7QeSy mike"
    ];
  };

  # Allow sudo without password
  security.sudo.wheelNeedsPassword = false;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    htop
  ];

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      # Having root access is nice for scripts that will update the system, otherwise
      # copying system files can be challenging. IMO password auth is a bigger security concern.
      PasswordAuthentication = false;
      PermitRootLogin = "yes";
    };
  };
  
  # Needed for TLS certificate creation and renewal
  #security.acme.acceptTerms = true;
  #security.acme.defaults = {
  #  email = "myemail@gmail.com";
  #  dnsProvider = "cloudflare";
  #  environmentFile = "/etc/cloudflare-api-token";
  #};

  # For those of you using proxmox, you can enable the QEMU Guest Agent to provide more visibility into the VM,
  # including system resource usage, and IP address allocation. More details can be found here:
  #   https://nixos.org/manual/nixos/stable/options#opt-services.qemuGuest.enable
  #services.qemuGuest.enable = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}

