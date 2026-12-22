{ ... }: 

{
  flake.nixosModules.mespritConfiguration = { config, pkgs, ... }: 
  {
    networking.hostName = "mesprit";

    environment.systemPackages = with pkgs; [
      hyfetch
    ];

    programs.bash = {
      completion.enable = true;
      shellAliases = {
        nrs = "sudo nixos-rebuild switch --flake ~/nix-dendritic/.#mesprit";
      };
    };

    services.openssh.enable = true;

    networking.firewall.allowedTCPPorts = [ 22 ];
    networking.firewall.allowedUDPPorts = [ 22 ]; 
  };
}
