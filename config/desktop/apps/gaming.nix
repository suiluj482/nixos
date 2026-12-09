{ config, lib, pkgs, home, ...}:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
  };
  environment.systemPackages = with pkgs; [
    # lutris
  ];

  # # terraria
  # networking.firewall.allowedUDPPorts = [ 7777 ];
  # networking.firewall.allowedTCPPorts = [ 7777 ];
} // 
home {
  home.packages = with pkgs; [
    steam
    # mindustry
    # lutris
  ];
}