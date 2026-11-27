{
  config,
  inputs,
  lib,
  ...
}:
{
  imports = [ inputs.luciole.homeModules.default ];

  options = {
    luciole.enable = lib.mkEnableOption "enable luciole";
  };

  config = lib.mkIf config.luciole.enable {
    programs.luciole = {
      enable = true;
    };
  };
}
