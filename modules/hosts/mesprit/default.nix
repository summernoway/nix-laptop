# entry point for mesprit gaming laptop
# imports self (for self.nixosModules) and inputs defined in flake.nix
{ self, inputs, ... }:

{ 
  flake.nixosConfigurations.mesprit = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_hw.nix
      base
      mespritConfiguration
      userSummer
      desktop
      devel
      gaming
    ];
  };
}
