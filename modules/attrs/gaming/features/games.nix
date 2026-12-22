{ ... }:

{
  flake.nixosModules.games = { config, pkgs, ... }:
  { 
  # assorted gaming-related packages go here
    environment.systemPackages = with pkgs; [
      dolphin-emu
      discord
      itgmania
      yarg
      wine
    ];
  };
}

