{
  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland.settings = {
      blurls = [ "waybar" ];
    };

    programs.waybar.style = ''
      /* ===== ChromeOS Shelf — Waybar Theme ===== */
      @define-color bg #1A1B20;
      @define-color text #E3E3E8;
      @define-color accent #7EC996;
      @define-color warning #FDD663;
      @define-color critical #F28B82;
      @define-color charging #81C995;

      * {
          font-family: "Roboto", "JetBrainsMono Nerd Font", sans-serif;
          font-weight: 500;
          font-size: 14px;
          min-height: 0;
      }

      /* ---------- Bar ---------- */
      window#waybar {
          background-color: alpha(@bg, 0.80);
          color: @text;
          border-radius: 24px 24px 24px 24px;
          border-top: 1px solid alpha(@text, 0.06);
          transition-property: background-color;
          transition-duration: 0.3s;
      }

      /* ========== LEFT MODULES ========== */

      /* Workspaces — pill indicators */
      #workspaces {
          margin: 6px 4px;
          padding: 0 6px;
          border-radius: 16px;
          background: alpha(@text, 0.06);
      }

      #workspaces button {
          all: unset;
          min-width: 20px;
          min-height: 8px;
          margin: 14px 4px;
          border-radius: 4px;
          background: alpha(@text, 0.25);
          transition: all 0.3s ease;
      }

      #workspaces button label {
          font-size: 0px;
          min-height: 0;
          margin: 0;
          padding: 0;
      }

      #workspaces button:hover {
          background: alpha(@text, 0.40);
      }

      #workspaces button.active,
      #workspaces button.active:hover {
          min-width: 8px;
          border-radius: 50%;
          background: @accent;
      }

      /* ========== CENTER MODULE ========== */

      /* ----- Date pill (standalone) ----- */
      #custom-date {
          padding: 1px 16px 0;
          margin: 6px 4px;
          border-radius: 18px;
          background: alpha(@text, 0.08);
          color: @text;
          font-size: 14px;
      }

      #custom-date:hover {
          background: alpha(@text, 0.12);
      }

      /* ========== RIGHT MODULES ========== */

      /* System tray */
      #tray {
          padding: 0 8px;
          margin: 8px 4px;
      }

      #tray > .passive {
          -gtk-icon-effect: dim;
      }

      #tray > .needs-attention {
          -gtk-icon-effect: highlight;
      }

      /* ----- Notification bell (standalone pill) ----- */
      #custom-notifications {
          padding: 1px 14px 0;
          margin: 6px 4px;
          border-radius: 18px;
          background: alpha(@text, 0.08);
          color: @text;
          font-size: 14px;
          transition: all 0.2s ease;
      }

      #custom-notifications:hover {
          background: alpha(@text, 0.12);
      }

      #custom-notifications.has-notifs {
          color: @text;
      }

      /* ----- System status pill group: clock | audio | net | bt | battery/power ----- */
      #pulseaudio,
      #network,
      #bluetooth,
      #battery,
      #custom-power {
          padding: 1px 10px 0;
          margin-top: 6px;
          margin-bottom: 6px;
          background: alpha(@text, 0.08);
          color: @text;
          transition: background 0.2s ease;
      }

      #pulseaudio:hover,
      #network:hover,
      #bluetooth:hover,
      #battery:hover,
      #custom-power:hover {
          background: alpha(@text, 0.12);
      }

      /* First in group — left rounded */
      #pulseaudio {
          border-radius: 18px 0 0 18px;
          padding-left: 14px;
          font-weight: 700;
      }

      /* Last in group — right rounded (battery on laptop, custom-power on desktop — mutually exclusive) */
      #battery,
      #custom-power {
          border-radius: 0 18px 18px 0;
          padding-right: 14px;
          margin-right: 6px;
      }

      /* ========== STATE VARIANTS ========== */

      #battery.warning {
          color: @warning;
      }

      #battery.critical {
          color: @critical;
      }

      #battery.charging {
          color: @charging;
      }

      #network.disconnected {
          color: alpha(@text, 0.40);
      }

      #bluetooth.disabled {
          color: alpha(@text, 0.30);
      }

      #pulseaudio.muted {
          color: alpha(@text, 0.40);
      }
    '';
  };
}