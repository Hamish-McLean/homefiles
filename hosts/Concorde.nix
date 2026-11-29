_: {
  imports = [
    ../default.nix
  ];

  # Custom profiles
  custom.homeProfiles = {
    core.enable = true;
  };
}
