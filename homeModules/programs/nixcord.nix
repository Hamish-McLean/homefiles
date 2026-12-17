/*
  Nixcord

  https://github.com/KaylorBen/nixcord
*/
{
  config,
  inputs,
  lib,
  ...
}:
{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  options = {
    nixcord.enable = lib.mkEnableOption "enables nixcord";
  };

  config = lib.mkIf config.nixcord.enable {
    programs.nixcord = {
      enable = true;
      config = {
        # Options at https://github.com/KaylorBen/nixcord/blob/main/docs/INDEX.md
        themeLinks = [
          # "https://github.com/catppuccin/discord/blob/main/themes/mocha.theme.css"
          # "https://raw.githubusercontent.com/catppuccin/discord/main/themes/mocha.theme.css"
          "https://catppuccin.github.io/discord/dist/catppuccin-mocha.theme.css"
        ];
        enabledThemes = [ "Catppuccin Mocha" ];
        # frameless = false;
        plugins = {
          # Plugin list at https://github.com/KaylorBen/nixcord/blob/main/docs/plugins.md
          alwaysAnimate.enable = true;
          accountPanelServerProfile.enable = true;
          alwaysExpandRoles.enable = true;
          betterFolders.enable = true;
          betterRoleContext.enable = true;
          betterSessions.enable = true;
          betterSettings.enable = true;
          betterUploadButton.enable = true;
          biggerStreamPreview.enable = true;
          # clearUrLs.enable = true; # Option no longer exists
          copyFileContents.enable = true;
          # copyUserUrLs.enable = true; # Option no longer exists
          crashHandler.enable = true;
          decor.enable = true;
          openInApp.enable = true;
          spotifyControls = {
            enable = true;
            # hoverControls = true; # Option does not exist. Has this been replaced?
            # useSpotifyUris = true; # ditto
          };
        };
      };
      discord = {
        electron = {
          enable = true;
          clientMod = "equicord";
        };
        # vencord.enable = true;
      };
      vesktop.enable = true;
    };
    # nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "discord" ];
  };
}
