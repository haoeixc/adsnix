{ modulesPath, lib, pkgs, ... }:

{
  imports = [
    (modulesPath + "/virtualisation/lxc-container.nix")
  ];

  # Container image: use the host Android kernel; do not install a guest kernel.
  boot.isContainer = true;

  networking.hostName = "nixos-droidspaces";
  networking.useDHCP = lib.mkDefault false;
  networking.firewall.enable = false;

  # Android assigns these supplementary group IDs for network socket access.
  users.groups.aid_inet.gid = 3003;
  users.groups.aid_net_raw.gid = 3004;

  users.users.root = {
    shell = pkgs.bashInteractive;
    extraGroups = [ "aid_inet" "aid_net_raw" ];
  };

  environment.systemPackages = with pkgs; [
    bashInteractive
    coreutils
    curl
    git
    iproute2
    iputils
    less
    nano
    procps
    util-linux
    vim
    wget
    which
    xz
  ];

  # Nix builds inside Android containers may not have the namespace features
  # required by Nix's sandbox. Disable the build sandbox; this does not disable
  # DroidSpaces container isolation.
  nix.settings = {
    sandbox = false;
    experimental-features = [ "nix-command" "flakes" ];
  };

  services.journald.extraConfig = ''
    Storage=volatile
    RuntimeMaxUse=64M
  '';

  system.stateVersion = "25.11";
}
