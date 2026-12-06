{
  stdenv,
  lib,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  openssl,
  glib,
  gtk3,
  gdk-pixbuf,
  cairo,
  webkitgtk_4_1,
  libsoup_3,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "pirateradiolauncher";
  version = "0.14.0";

  src = fetchurl {
    url = "https://github.com/KnockoutCity-Pirate-Radio/PirateRadio-Artifacts/releases/download/launcher-v${finalAttrs.version}/Pirate.Radio.Launcher_${finalAttrs.version}_amd64.deb";
    hash = "sha256-LVQEhQQtiuBvAfXI+PxktREXhIcY79ui7wCoBp+571s=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
  ];

  buildInputs = [
    openssl
    glib
    gtk3
    gdk-pixbuf
    cairo
    webkitgtk_4_1
    libsoup_3
    stdenv
  ];

  strictDeps = true;
  __structuredAttrs = true;

  installPhase = ''
    runHook preInstall

    mkdir $out
    mv usr/* $out

    runHook postInstall
  '';

  meta = {
    description = "An unofficial launcher for the game Knockout City";
    homepage = "https://kocity.cc/launcher";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    license = lib.licenses.unfree;
    maintainers = lib.maintainers.liamthexpl0rer;
    mainProgram = "launcher";
    platforms = [ "x86_64-linux" ];
  };
})
