{ config, pkgs, ... }:

{
    # -- User configs.
    users.users = {
        "cathie" = {
            extraGroups = [ "gamemode" ]; # Gamemode optimisations.
        };
    };

    # -- Packages.
    environment.systemPackages = [
        pkgs.vulkan-tools # FOSS. Provides vulkaninfo command.
        pkgs.mangohud # FOSS. Vulkan performance overlay.

        pkgs.heroic # FOSS. Epic Games, GOG, and Amazon Prime launcher.
        pkgs.prismlauncher # FOSS. Minecraft launcher.
    ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [ ];
    };

    # -- Steam.
    programs.steam = {
        # Proprietary. PC video gaymes launcher.
        enable = true;
        extraCompatPackages = [
            pkgs.proton-ge-bin # Community fork of Proton.
        ];
        package = pkgs.steam.override {
            extraPkgs = pkgs: [
                pkgs.kdePackages.breeze # Fix missing system cursor.
            ];
        };
    };

    # -- Misc.
    programs.gamescope.enable = true; # SteamOS window management. https://wiki.archlinux.org/title/Gamescope.
    programs.gamemode.enable = true; # Gaming optimisations. https://wiki.archlinux.org/title/GameMode.
}
