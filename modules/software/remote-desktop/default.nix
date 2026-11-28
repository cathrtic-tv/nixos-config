{ config, pkgs, ... }:

{
  # -- Packages.
  environment.systemPackages = [
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
      "com.moonlight_stream.Moonlight" # Verified. FOSS. Remote PC streaming client for Sunshine.
    ];
  };

  # -- Sunshine.
  services.sunshine = {
    enable = true;
    capSysAdmin = true;
    openFirewall = true;
    autoStart = false;
  };
}
