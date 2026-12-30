{ lib, fetchurl, appimageTools }: let
  pname = "biyori";
  version = "0.21.0";

  src = fetchurl {
    url = "https://github.com/Venipa/Biyori/releases/download/v${version}/Biyori-${version}-linux-x64.AppImage";
    hash = "sha256-Tn7y1mj7zGNwm0OBx8TskfPbEMV14FYJXfoV0WA0hlQ=";
  };
  appimageContents = appimageTools.extract {inherit pname version src;};
in
    appimageTools.wrapType2 {
      inherit pname version src;
      extraInstallCommands = ''
        install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
        substituteInPlace $out/share/applications/${pname}.desktop \
          --replace 'Exec=AppRun' 'Exec=${pname}'
        cp -r ${appimageContents}/usr/share/icons $out/share
      '';

      meta = {
          description = "Biyori is a desktop anime tracker";
          homepage = "https://biyori.moe/";
          license = lib.licenses.asl20;
          platforms = lib.platforms.linux;
        };
    }
