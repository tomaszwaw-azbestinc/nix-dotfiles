{ appimageTools, fetchurl }:
appimageTools.wrapType2 {
  pname = "Biyori";
  version = "0.19.3";

  src = fetchurl {
    url = "https://github.com/Venipa/Biyori/releases/download/v${version}/Biyori-v${version}-linux-x64.AppImage";
    hash = "sha256-b8c3997831f8fdcb55c4884efb822443d74a3aace064e27fdc7abe922855efdf";
  };
}
