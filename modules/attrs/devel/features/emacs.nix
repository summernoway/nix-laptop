{ ... }:

{
  flake.nixosModules.emacs = { config, pkgs, ... }:
  { 
    services.emacs = {
      enable = true;
      package = pkgs.emacs;
      install = true;
      defaultEditor = true;
    };
    
    # vterm doesn't compile so just installed with nixpkgs
    environment.systemPackages = with pkgs; [
      emacsPackages.vterm
      emacsPackages.vterm-toggle
    ];

    fonts.packages = with pkgs; [
      nerd-fonts.ubuntu
      nerd-fonts.ubuntu-sans
      nerd-fonts.ubuntu-mono
    ];
  };
}

