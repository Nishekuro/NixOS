{pkgs, ...}: let
  gostrus = pkgs.stdenvNoCC.mkDerivation {
    pname = "gostrus";
    version = "1.0";
    src = ../fonts/GTRS_font;
    dontUnpack = true;
    installPhase = ''
      mkdir -p $out/share/fonts/truetype
      cp $src/GTRS_RtpA.ttf $out/share/fonts/truetype/gostrus-type-a.ttf
      cp $src/GTRS_RtpB.ttf $out/share/fonts/truetype/gostrus-type-b.ttf
      cp $src/GTRS_StpB.ttf $out/share/fonts/truetype/gostrus-type-sb.ttf
    '';
  };
in {
  fonts.packages = [gostrus];
}
