_: {
  imports = [
    ../default.nix
  ];

  # Custom options
  vscodium.enable = false;

  # Custom profiles
  custom.homeProfiles = {
    core.enable = true;
  };
}
