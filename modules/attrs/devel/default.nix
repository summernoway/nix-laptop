# group of shared modules that i use for development/coding.
{ self, ... }:

{
  flake.nixosModules.devel = { ...}: 
    let 
      modules = with self.nixosModules; [
        emacs
      ];
    in 

  {
    imports = modules;
  };  
}
