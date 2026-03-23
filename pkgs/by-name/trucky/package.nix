{
  appimageTools,
  lib,
  requireFile,
  version ? "3.8.2"
}:

let
  pname = "trucky";
  inherit version;

  src =
    let
    sources = {
      "${version}" = {
        name = "Trucky.AppImage";
        hash = "sha256-8F6tIyooqzjgH2+qHsaoFwJkFzzW07fjqK9znDW/AyA=";
      };
    };
    in
    requireFile {
      inherit (sources."${version}") name hash;
      url = "https://truckyapp.com/client-download-linux";
    };

in
appimageTools.wrapType2 rec {
  inherit pname version src;

  extraBwrapArgs = [ "--setenv QT_QPA_PLATFORM xcb" ];

  extraInstallCommands =
    let
      contents = appimageTools.extract { inherit pname version src; };
    in
    ''
      install -Dm444 ${contents}/trucky-electron.desktop $out/share/applications/trucky-electron.desktop
      substituteInPlace $out/share/applications/trucky-electron.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=${pname}'

      install -Dm444 ${contents}/trucky-electron.png $out/share/icons/hicolor/48x48/apps/trucky-electron.png
    '';
}