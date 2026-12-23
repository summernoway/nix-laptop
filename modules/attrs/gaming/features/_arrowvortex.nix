{
  stdenv,
  lib,
  fetchFromGitHub,
  cmake,
  nasm,
  ninja,
  pkg-config,
  alsa-lib,
  aubio,
  ffmpeg,
  freetype,
  hidapi,
  ibus,
  iir1,
  libmad,
  libjack2,
  libogg,
  libvorbis,
  libdecor,
  libthai,
  fribidi,
  libGL,
  libpulseaudio,
  libusb1,
  libx11,
  libxcursor,
  libxext,
  libxfixes,
  libxi,
  libxinerama,
  libxkbcommon,
  libxrandr,
  libxrender,
  libxscrnsaver,
  libxtst,
  mesa,
  pipewire,
  sdl3,
  stb,
  sndio,
  vulkan-loader,
  wayland,
  makeDesktopItem,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "arrowvortex";
  version = "1.1.0";
  
  src = fetchFromGitHub {
    owner = "uvcat7";
    repo = "ArrowVortex";
    tag = "v${finalAttrs.version}";
    hash = "sha256-D+15yLcuxtUVlkPQMtxuRy/sNZlM9w7+eNkFfXqS3I8=";
  };

  # Upstream gets these from vcpkg's CMake helpers, which nixpkgs doesn't have.
  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail "find_package(Aubio CONFIG NAMES aubio Aubio)" \
        "find_package(PkgConfig REQUIRED)
         pkg_check_modules(AUBIO REQUIRED IMPORTED_TARGET GLOBAL aubio)
         add_library(Aubio::aubio ALIAS PkgConfig::AUBIO)" \
      --replace-fail "find_package(FFMPEG REQUIRED)" \
        "pkg_check_modules(FFMPEG REQUIRED libavcodec libavformat libavutil libswresample)" \
      --replace-fail "find_package(Stb REQUIRED)" \
        "find_path(Stb_INCLUDE_DIR stb_image.h PATH_SUFFIXES stb REQUIRED)"
  '';  

  buildInputs = [
    alsa-lib
    aubio
    ffmpeg
    freetype
    hidapi
    ibus
    iir1
    libmad
    libjack2
    libogg
    libvorbis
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
    stb
    sdl3
    sndio
    vulkan-loader
    wayland
  ];

  nativeBuildInputs = [
    cmake
    nasm
    pkg-config
  ];

  cmakeFlags = [
    # Stops CMakeLists.txt from including /opt/vcpkg.
    (lib.cmakeFeature "CMAKE_TOOLCHAIN_FILE" "/dev/null")
    # Skips the clang-format target.
    (lib.cmakeBool "YML" true)
  ];

  # `cmake --install` puts the binary and its data together in $out/bin.
  postInstall = ''
    ln -s ArrowVortex $out/bin/arrowvortex
    install -Dm644 ../arrowvortex.desktop -t $out/share/applications
    install -Dm644 "../bin/assets/arrow vortex icon.png" $out/share/pixmaps/arrowvortex.png
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Simfile editor for StepMania";
    homepage = "https://github.com/uvcat7/ArrowVortex";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
    mainProgram = "arrowvortex";
  };
})
  
 
