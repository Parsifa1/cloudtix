{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation rec {
  pname = "fonts";
  version = "1ea92c38088fd30ddcf7d263ead735cbac0fb6aa";

  src = fetchurl {
    url = "https://github.com/Parsifa1/Fonts/archive/${version}.tar.gz";
    hash = "sha256-8DVykRVN1FL6Rtbwn25Zp5IY6X9WkT5ZGrGCxI5dm7U=";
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
