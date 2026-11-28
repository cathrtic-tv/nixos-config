{ config, pkgs, ... }:

{
  # -- Packages.
  environment.systemPackages = [
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
      "com.core447.StreamController" # Verified. FOSS. Elgato Stream Deck manager with plugins.
    ];
  };

  # -- Misc.
  programs.kdeconnect.enable = true;
  services.hardware.openrgb.enable = true;
}
