{ ... }:

{
  flake.nixosModules.plasma = { config, pkgs, ... }:
  {
    services = {
      desktopManager.plasma6.enable = true;
      displayManager.plasma-login-manager.enable = true;
    };
    environment.systemPackages = with pkgs; [
      mpv
      
      kdePackages.karousel 
    ]; 
  };
}
