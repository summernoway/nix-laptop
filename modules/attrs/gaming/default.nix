# group of shared modules that i use for gaming systems (gaming).
{ self, ... }:

{
  flake.nixosModules.gaming = {...}: 
    let 
      modules = with self.nixosModules; [
        steam
      ];
    in 

  {
    imports = modules;
  };
  
  # assorted gaming-related packages go here
  environment.systemPackages = with pkgs; [
    dolphin-emu
    itgmania
    yarg
  ];
}
