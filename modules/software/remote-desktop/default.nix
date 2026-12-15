{ config, pkgs, ... }:

{
    # -- Packages.
    environment.systemPackages = [ ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [
            "com.moonlight_stream.Moonlight" # Verified. FOSS. Remote PC streaming client.
        ];
    };

    # -- Sunshine.
    services.sunshine = {
        # FOSS. Streaming host for Moonlight.
        enable = true;
        capSysAdmin = true;
        openFirewall = true;
        autoStart = false;
    };
}
