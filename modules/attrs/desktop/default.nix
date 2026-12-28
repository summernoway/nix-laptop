# group of shared modules that i use in graphical systems (desktop).
{ self, ... }:

{
  flake.nixosModules.desktop = {...}: 
    let 
      modules = with self.nixosModules; [
        audio
        bluetooth
        firefox
        networkManager
        plasma
      ];
    in 

    environment.systemPackages = with pkgs; [
      mpv
    ];

  {
    imports = modules;
  };
}
