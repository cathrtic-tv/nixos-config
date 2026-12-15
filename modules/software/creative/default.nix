{ config, pkgs, ... }:

{
    # -- Packages.
    environment.systemPackages = [
        pkgs.blender # FOSS. 3D modeling, animating, rendering, and editing.
        pkgs.davinci-resolve # Proprietary. Free video editing, and post-production.

        pkgs.lmms # FOSS. Music composition, and mixing.
        pkgs.audacity # FOSS. Audio editing and recording, and image databending.
    ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [
            "org.inkscape.Inkscape" # Verified. FOSS. Vector graphics editor.
            "org.kde.krita" # Verified. FOSS. 2D painting and animating.
            "io.github.CyberTimon.RapidRAW" # Verified. FOSS. Non-destrictive image editor.
        ];
    };
}
