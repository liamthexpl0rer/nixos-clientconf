{
  flake.modules.homeManager.brave = { pkgs, ... }: {
    programs.chromium = {
      enable = true;
      package = pkgs.brave;
      extensions = [
        { id = "nngceckbapebfimnlniiiahkandclblb"; } # Bitwarden Password Manager
        { id = "dphilobhebphkdjbpfohgikllaljmgbn"; } # SimpleLogin by Proton
        { id = "mafpmfcccpbjnhfhjnllmmalhifmlcie"; } # Snowflake
        { id = "dhdgffkkebhmkfjojejmpbldmpobfkfo"; } # Tampermonkey
        { id = "hhinaapppaileiechjoiifaancjggfjm"; } # Web Scrobbler
      ];
      commandLineArgs = [
        "--disable-features=WebRtcAllowInputVolumeAdjustment"
        # "--webrtc-ip-handling-policy=disable_non_proxied_udp"
        "--disable-sync-types='PASSWORDS,AUTOFILL,TYPED_URLS,APPS'"
      ];
    };

    wayland.windowManager.hyprland.settings.window_rule = [
      {
        match.title = "_crx_nngceckbapebfimnlniiiahkandclblb";
        float = true;
      }
    ];
  };
}
