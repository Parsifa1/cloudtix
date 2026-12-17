{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation rec {
  pname = "fonts";
  version = "828cdd3dc52fba5904a6407d9ffecb9995ee0e9c";

  src = fetchurl {
    url = "https://github.com/Parsifa1/Fonts/archive/${version}.tar.gz";
    hash = "sha256-qf79lGLfXKNMOWaetfKCoCVVoTO7F8I/ZbioSbhMGd0=";
  };

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/fonts/truetype
    mv *.ttf $out/share/fonts/truetype

    runHook postInstall
  '';

  meta = with lib; {
    homepage = "https://github.com/Parsifa1/Fonts";
    description = "my fonts";
    license = licenses.ofl;
    platforms = platforms.all;
  };
}
