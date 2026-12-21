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
  
  hardware.graphics.enable32Bit = true;

}
