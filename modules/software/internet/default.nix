{ config, pkgs, ... }:

{
  # -- Packages.
  environment.systemPackages = [
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
      # Added in /systems/__common/software.nix.
#       "org.mozilla.firefox" # Verified. FOSS. Firefox.

      "app.zen_browser.zen" # Verified. FOSS. Firefox fork, cool features.
      "org.torproject.torbrowser-launcher" # Verified. FOSS. Firefox fork, uses the Tor network.
      "io.github.ungoogled_software.ungoogled_chromium" # Verified. FOSS. Chromium fork, removes Google web services.

      "org.telegram.desktop" # Verified. FOSS. Instant messaging and social media.
      "com.discordapp.Discord" # Verified. Proprietary. Instant messaging and VoIP.
      "dev.vencord.Vesktop" # Verified. FOSS. Privacy focused Discord client with Vencord.

      "org.mozilla.thunderbird" # Verified. FOSS. Email client.
    ];
  };

  # -- VPN.
#   services.mullvad-vpn = {
#     enable = true;
#     package = pkgs.mullvad;
#   };
}
