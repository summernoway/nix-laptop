# contains basic programs and configurations that are designed to be shared across systems
{ ... }:

{
  # defines a nixos module called base
  flake.nixosModules.base = { pkgs, ...}: 
  {    
    # base programs, installed system wise on each system
    environment.systemPackages = with pkgs; [
      wget
      git
      btop
      cifs-utils
      vim
      _7zz-rar
    ];
    
    # base configuration
    # enables nix-command and flakes
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    # sorry RMS
    nixpkgs.config.allowUnfree = true;

    # locale/timezone
    time.timeZone = "Europe/London";
    i18n.defaultLocale = "en_GB.UTF-8";
    
    # shared firewall configuration
    networking.firewall.allowedTCPPorts = [ 22 ];
    networking.firewall.allowedUDPPorts = [ 22 ];
    
    # bootloader configuration
    boot.loader.systemd-boot.enable = true;
  };
}
      
