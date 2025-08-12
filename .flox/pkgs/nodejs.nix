{ nodejs_24, fetchurl }:

let
  version = "24.4.1";
  sha256 = null;

in nodejs_24.overrideAttrs (oldAttrs: {
  inherit version sha256;
  src = fetchurl {
    url = "https://nodejs.org/dist/v${version}/node-v${version}.tar.xz";
    inherit sha256;
  };
})

