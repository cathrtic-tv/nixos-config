{ config, pkgs, ... }:

{
    # -- Packages.
    nixpkgs.config.allowUnfree = true;
    environment.systemPackages = [
        pkgs.fastfetch # FOSS. Information about the system.
        pkgs.smartmontools # FOSS. Information about drive health.
        pkgs.htop
        pkgs.btop
    ];

    # -- Flatpak packages.
    services.flatpak = {
        enable = true;
        remotes = [
            {
                name = "flathub";
                location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
            }
        ];

        packages = [
            # "com.github.tchx84.Flatseal" # Verified. FOSS. Flatpak permissions manager.
            "org.kde.kate" # Verified. FOSS. Basic code editor.
            "org.mozilla.firefox" # Verified. FOSS. Firefox.
            "org.keepassxc.KeePassXC" # Verified. FOSS. Local password manager.
        ];
    };
}
