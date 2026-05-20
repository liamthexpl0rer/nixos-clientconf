{
  fetchurl,
  appimageTools,
  lib,
}:

let
  pname = "knockoutcitylauncher";
  version = "2.4.6";

  src = fetchurl {
    url = "https://github.com/kocxyz/Launcher/releases/download/v${version}/Knockoutcitylauncher.AppImage";
    hash = "sha256-TYHOd4fbh4L8YKfPfiic5Qajv0nfM7REoI7kXZhbrFw=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 rec {
  inherit pname version src;

  extraBwrapArgs = [ "--setenv QT_QPA_PLATFORM xcb" ];

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/knockoutcitylauncher.desktop $out/share/applications/knockoutcitylauncher.desktop
    substituteInPlace $out/share/applications/knockoutcitylauncher.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

    install -Dm444 ${appimageContents}/knockoutcitylauncher.png $out/share/icons/hicolor/48x48/apps/knockoutcitylauncher.png
  '';

  meta = {
    description = "Unofficial Knockout City Launcher";
    homepage = "https://kocity.xyz/";
    downloadPage = "https://github.com/kocxyz/Launcher/releases";
    license = lib.licenses.unfree;
    maintainers = [ lib.maintainers.liamthexpl0rer ];
    platforms = lib.platforms.all;
  };
}