{
  config,
  inputs,
  lib,
  ...
}:
let
  colours = config.custom.homeModules.core.catppuccin.colours;
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  options = {
    umbriel.enable = lib.mkEnableOption "enable umbriel";
  };

  config = lib.mkIf config.umbriel.enable {
    programs.umbriel = {
      enable = true;
      settings = {
        # appearance
        colors = {
          accent_primary = colours.accent.hex;
          accent_secondary = colours.green.hex;
          backdrop = colours.crust.hex;
          background = colours.mantle.hex;
          border = {
            focused = colours.accent.hex;
            outer = colours.mantle.hex;
            unfocused = colours.surface0.hex;
          };
          error = colours.red.hex;
          insert_hint = colours.sky.hex;
          overview = {
            badge = colours.accent.hex;
            workspace_background = colours.crust.hex;
          };
          shadow = colours.crust.hex;
          text_muted = colours.subtext0.hex;
          text_primary = colours.text.hex;
          warning = colours.peach.hex;
        };
        # environment = {};
        general = {
          autostart = [ "noctalia" ];
          focus_on_activate = true;
          honor_restored_maximize = true;
          show_cheatsheet = true;
        };
        hot_corners = {
          top_left = {
            action = "overview-toggle";
            enabled = true;
          };
        };
        input = {
          focus = {
            follows_mouse = "sloppy";
          };
          keyboard.layout = "gb";
          touchpad = {
            natural_scroll = true;
            tap = true;
          };
        };
        keybinds = import ./keybinds.nix { };
        layout = {
          mode = "scrolling"; # or "dwindle"
        };
        output = {
          "DP-2" = {
            focus_at_startup = true;
            hdr = "auto";
            position = [
              0
              0
            ];
            vrr = "always"; # or "fullscreen"
          };
          "HDMI-A-1" = {
            position = [
              1920
              (-600)
            ];
            transform = "270";
          };
        };
        window_rule = [
          {
            match.app_id = "^firefox$";
            border_color_focused = colours.peach.hex; # "#fab387";
          }
          {
            match.app_id = "^Spotify$";
            border_color_focused = colours.green.hex;
          }
          {
            match.app_id = "^steam$";
            border_color_focused = colours.blue.hex;
          }
        ];
        workspaces.back_and_forth = true;
      };
    };
  };
}
