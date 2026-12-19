{
  fetchurl,
  appimageTools,
  lib,
}:

appimageTools.wrapType2 (finalAttrs: {
  pname = "fleet-uplink";
  version = "0.1.280";

  src = fetchurl {
    url = "https://sc-fleet-organizer.com/downloads/linux/FleetUplink-linux.AppImage?v=${finalAttrs.version}";
    hash = "sha256-ZeroToFDmraJppaJhdXX5T6rLPcKzl37UODq24NbTQM=";
  };

  # extraBwrapArgs = [ "--setenv QT_QPA_PLATFORM xcb" ];

  extraInstallCommands = ''
    install -Dm444 ${finalAttrs.contents}/FleetUplink.desktop $out/share/applications/FleetUplink.desktop
    install -Dm444 ${finalAttrs.contents}/FleetUplink.png $out/share/icons/hicolor/48x48/apps/FleetUplink.png
  '';

  meta = {
    description = "Unofficial fleet organizer for Star Citizen";
    homepage = "https://sc-fleet-organizer.com/";
    license = lib.licenses.unfree;
    maintainers = [ lib.maintainers.liamthexpl0rer ];
    platforms = lib.platforms.all;
  };
})
