{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.custom.homeProfiles.desktop;
in
{
  options.custom.homeProfiles.desktop = {
    enable = mkEnableOption "Enable desktop profile";
  };

  config = mkIf cfg.enable {
    custom.homeModules = {
      core.catppuccin.cursors.enable = mkDefault true;
    };

    # Desktop
    anyrun.enable = mkDefault false;
    cosmic.enable = mkDefault false;
    fuzzel.enable = mkDefault false;
    gnome_config.enable = mkDefault false;
    gtk_config.enable = mkDefault true;
    hyprland.enable = mkDefault false;
    luciole.enable = mkDefault true;
    mime-defaults.enable = mkDefault true;
    niri.enable = mkDefault false;
    noctalia.enable = mkDefault true;
    plasma.enable = mkDefault false;
    qt_config.enable = mkDefault true;
    umbriel.enable = mkDefault true;
    walker.enable = mkDefault false;

    # Programs
    feh.enable = mkDefault true;
    firefox.enable = mkDefault true;
    flatpak.enable = mkDefault false;
    freetube.enable = mkDefault true;
    ghostty.enable = mkDefault false;
    kitty.enable = mkDefault true;
    librewolf.enable = mkDefault false;
    nixcord.enable = mkDefault true;
    obsidian.enable = mkDefault true;
    spicetify.enable = mkDefault true;
    tailscale-gui.enable = mkDefault true;
    thunderbird.enable = mkDefault true;
    vscodium.enable = mkDefault false;
    zathura.enable = mkDefault true;
    zed-editor.enable = mkDefault true;
    zen.enable = mkDefault false;

    # Utils
    aerc.enable = mkDefault true;
    cava.enable = mkDefault true;
    gh-dash.enable = mkDefault true;
    gitui.enable = mkDefault true;
    pandoc.enable = mkDefault true;
    rbw.enable = mkDefault true;
    spotify-player.enable = mkDefault true;
    # tgt.enable = mkDefault true;

    # Services
    services.opensnitch-ui.enable = mkDefault true;

    home.sessionVariables = {
      BROWSER = "firefox";
      EDITOR = "nvim";
      TERMINAL = "kitty";
      TERM = "kitty";
    };

    # Packages
    home.packages = with pkgs; [
      blueman # Bluetooth config tool
      bluetui # bluetooth tui
      calibre # ebook manager
      ddgr # duck duck go browser
      gimp
      gping # ping with graph
      imagemagick # image manipulation
      impala # wifi tui
      inkscape
      karere # Whatsapp client
      libreoffice-qt # QT version of libreoffice
      moonlight-qt
      mosh # mobile shell (ssh replacement)
      nmgui # Network manager GUI
      # opensnitch-ui # Application firewall
      resources # Task manager GUI
      rpi-imager # Raspberry pi imager
      sl # steam locomotive
      terminal-toys # terminal screensaver animations
      qalculate-gtk # Calculator
      qbittorrent # Torrent client
      wiremix # audio tui for pipewire
      wl-clipboard
      zapzap # Whatsapp client
      zotero

      # File managers
      lxqt.pcmanfm-qt
      nautilus
      thunar

      # Unstable packages
      unstable.tuxedo # tui for todo.txt
    ];
  };
}
