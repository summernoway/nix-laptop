# group of shared modules that i use for gaming systems (gaming).
{ self, ... }:

{
  flake.nixosModules.gaming = { ...}: 
    let 
      modules = with self.nixosModules; [
        games
        steam
      ];
    in 

  {
    imports = modules;
  };  
}
