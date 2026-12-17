{
  config,
  inputs,
  lib,
  ...
}:
with lib;
let
  cfg = config.custom.homeModules.core.catppuccin;
  colours =
    if cfg.enable then
      let
        inherit (config.catppuccin.sources) palette;
        inherit (config.catppuccin) flavor accent;
        rawColors = (lib.importJSON "${palette}/palette.json").${flavor}.colors;
      in
      rawColors // { accent = rawColors.${accent}; }
    else
      { };
in
{
  imports = [ inputs.catppuccin.homeModules.catppuccin ];

  options.custom.homeModules.core.catppuccin = {
    enable = mkEnableOption "Enable catppuccin theme";
    cursors.enable = mkEnableOption "Enable catppuccin cursors";
    colours = lib.mkOption {
      type = lib.types.attrsOf lib.types.attrs;
      readOnly = true;
      default = colours;
    };
  };

  config = mkIf cfg.enable {
    catppuccin = {
      autoEnable = true;
      accent = "sapphire";
      cache.enable = true;
      enable = true;
      flavor = "mocha";
    };

    catppuccin.cursors = mkIf cfg.cursors.enable {
      enable = true;
      flavor = config.catppuccin.flavor;
      accent = config.catppuccin.accent;
    };
  };
}
