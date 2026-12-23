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
      (callPackage ./_arrowvortex.nix { })
    ];


    programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
        # Add any missing dynamic libraries for unpackaged programs
        # here, NOT in environment.systemPackages
        alsa-lib
        hidapi
        ibus
        libjack2
        libdecor
        libthai
        fribidi
        libGL
        libpulseaudio
        libusb1
        libx11
        libxcursor
        libxext
        libxfixes
        libxi
        libxinerama
        libxkbcommon
        libxrandr
        libxrender
        libxscrnsaver
        libxtst
        mesa
        pipewire
        sndio
        vulkan-loader
        wayland
    ];

  };
}

