{
  config,
  lib,
  ...
}:
{
  options = {
    firefox.enable = lib.mkEnableOption "enable firefox";
  };

  config = lib.mkIf config.firefox.enable {
    programs.firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";
      # nativeMessagingHosts = [ pkgs.firefoxpwa ];
    };
    programs.firefoxpwa = {
      enable = true;
    };
    catppuccin.firefox = {
      accent = "peach";
      force = true;
    };
    nixpkgs.config.permittedInsecurePackages = [
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
    ];
  };
}
