{
  stdenvNoCC,
  fetchFromGitHub,
  lib,
}:

stdenvNoCC.mkDerivation {
  pname = "styleglobal6-kde";
  version = "0-unstable-2025-12-14";

  src = fetchFromGitHub {
    owner = "L4ki";
    repo = "Style-Plasma-Themes";
    rev = "0c622970109e9541d55164d98847ca0a6e630554";
    hash = "sha256-zdw4gio0OD+qpUPDWJaJ3KVau1xhNuHA0GMHrP/UMMA=";
  };

  installPhase = ''
    mkdir -p "$out/share/plasma/desktoptheme/Style-Global-6"
    mkdir -p "$out/share/color-schemes"
    mkdir -p "$out/share/aurorae/themes"
    mkdir -p "$out/share/wallpapers/"

    cp -rd "Style Global Themes/Style-Global-6"/* -t "$out/share/plasma/desktoptheme/Style-Global-6/"
    cp -rd "Style Window Decorations/Style-Dark-Color-Aurorae-6" -t "$out/share/aurorae/themes/"
    cp -rd "Style Color Schemes"/* -t "$out/share/color-schemes/"
    cp -rd "Style Wallpapers"/* -t "$out/share/wallpapers/"
  '';
}
