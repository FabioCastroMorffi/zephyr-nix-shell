{
  pkgs ? import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/b6018f87da91d19d0ab4cf979885689b469cdd41.tar.gz";
    sha256 = "0ln4yw7z3g9lb0x081hc0pd2j1wsx2qqf6bgmwwvdbkcl4bcy1dp";
  }) {
    overlays = [
      (final: prev: {
        pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
          (pyFinal: pyPrev: {
            spsdk-pyocd = pyPrev.spsdk-pyocd.overridePythonAttrs {
              dontCheckRuntimeDeps = true;
            };
            vermin = pyPrev.vermin or (pyFinal.buildPythonPackage {
              pname = "vermin";
              version = "1.6.0";
              format = "wheel";

              src = pkgs.fetchurl {
                url = "https://files.pythonhosted.org/packages/2e/98/1a2ca43e6d646421eea16ec19977e2e6d1ea9079bd9d873bfae513d43f1c/vermin-1.6.0-py2.py3-none-any.whl";
                hash = "sha256-8fqe5A9ZmD3EDgR36ysfqAYaPfTDsrzzSa3UYqVhDvs=";
              };
            });
          })
        ];
      })
    ];
  },
}:

let
  zephyrSrc = builtins.fetchTarball {
    url = "https://github.com/zephyrproject-rtos/zephyr/archive/28af05ca658cbacf745fd5b099566311c58ccb1d.tar.gz";
    sha256 = "sha256-9ivBfEF0rLl5g95w7SiR4IU00NdC++PVbqCc0QQuun8=";
  };
  zephyr = pkgs.callPackage (builtins.fetchTarball {
    url = "https://github.com/nix-community/zephyr-nix/archive/89c7227890bd616fbc7676c2e234188e55538b18.tar.gz";
    sha256 = "0y63pj8f9vrg2b7ccvj8g1r3rmgi4j4vfx064y3gvs2aja4mnpi1";
  }) {
    zephyr-src = zephyrSrc;
  };
in
pkgs.callPackage ./zephyr-shell.nix { inherit zephyr zephyrSrc; }
