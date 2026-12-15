{ config, pkgs, ... }:

{
    # -- Packages.
    environment.systemPackages = [
        pkgs.fontforge # FOSS. Font editor.
    ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [
            "org.keepassxc.KeePassXC" # Verified. FOSS. Local password manager.

            "md.obsidian.Obsidian" # Verified. Proprietary. Note taking and knowledge base management.
            "org.libreoffice.LibreOffice" # Verified. FOSS. Office apps suite.
            "com.github.jeromerobert.pdfarranger" # Verified. FOSS. PDF rearragnger and editor.
        ];
    };
}
