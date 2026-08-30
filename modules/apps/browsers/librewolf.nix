{ inputs, ... }: {
  flake.modules.homeManager.librewolf = { pkgs, ... }: {
    nixpkgs.overlays = [
      inputs.nur.overlays.default
    ];

    programs.librewolf = {
      enable = true;

      profiles.default = {
        id = 0;
        isDefault = true;
        name = "Default";
        extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
          ublock-origin
          bitwarden
          web-scrobbler
        ];
        search = {
          default = "startpage";
          engines = {
            nix-packages = {
              name = "Nix Packages";
              urls = [
                {
                  template = "https://search.nixos.org/packages";
                  params = [
                    {
                      name = "type";
                      value = "packages";
                    }
                    {
                      name = "query";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];

              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedAliases = [ "@np" ];
            };

            nixos-wiki = {
              name = "NixOS Wiki";
              urls = [ { template = "https://wiki.nixos.org/w/index.php?search={searchTerms}"; } ];
              iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
              definedAliases = [ "@nw" ];
            };
          };
        };
        settings = {
          # Enable HTTPS-Only Mode
          "dom.security.https_only_mode" = true;
          "dom.security.https_only_mode_ever_enabled" = true;
          # Privacy settings
          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.socialtracking.enabled" = true;
          "privacy.partition.network_state.ocsp_cache" = true;
          # WebRTC settings
          "media.peerconnection.ice.relay_only" = true;
          "media.getusermedia.audio.processing.agc.enabled" = false;
        };
      };
    };
  };
}
