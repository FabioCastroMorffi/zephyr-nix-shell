{
  mkShell,
  zephyr,
  zephyrSrc,
  cmake,
  ninja,
  dtc,
  gperf,
  ccache,
  qemu,
  openocd,
  picocom,
  icu,
}:

let
  sdk = zephyr.sdks."0_16".sdk.override {
    targets = [ "arm-zephyr-eabi" ];
  };
in
mkShell {
  packages = [
    sdk
    zephyr.pythonEnv
    zephyr.hosttools-nix
    cmake
    ninja
    dtc
    gperf
    ccache
    qemu
    openocd
    picocom
    icu
  ];

  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = "1";
  ZEPHYR_TOOLCHAIN_VARIANT = "zephyr";
  ZEPHYR_SDK_INSTALL_DIR = "${sdk}";
  ZEPHYR_BASE = "${zephyrSrc}";

  shellHook = ''
    export PATH="$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin:$PATH"
  '';
}
