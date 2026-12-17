{
  config,
  lib,
  ...
}:
{
  options = {
    starship.enable = lib.mkEnableOption "enables starship";
  };
  config = lib.mkIf config.starship.enable {
    programs.starship = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
      presets = [ "nerd-font-symbols" ];
      settings = {
        add_newline = true;
        format = "$os$all";
        nix_shell = {
          format = "(via [$symbol]($style)[\($name\)]($style)) ";
          heuristic = true;
          impure_msg = "";
        };
        os = {
          symbols.NixOS = "[  ](sapphire)";
          # style = "sapphire";
          disabled = false;
        };
        shell = {
          bash_indicator = " ";
          fish_indicator = "[󰈺 ](peach)"; #    󰈺
          nu_indicator = "[nu](green)";
          disabled = false;
        };
      };

    };

    catppuccin.starship.enable = true;
  };
}
