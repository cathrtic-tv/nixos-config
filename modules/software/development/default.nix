{ config, pkgs, ... }:

{
    # -- Packages.
    environment.systemPackages = [
        pkgs.vscodium # FOSS. Community-driven distribution of VSCode.
        pkgs.godot # FOSS. 2D and 3D game engine.

        pkgs.nixfmt # FOSS. Official Nix formatter.
        pkgs.nodejs_26 # FOSS. JavaScript runtime, and package manager.
    ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [
            "org.kde.kate" # Verified. FOSS. Basic code editor.
            "com.usebottles.bottles" # Verified. FOSS. Runs Windows software on Linux.
        ];
    };

    # -- Git.
    programs.git.enable = true; # FOSS. Version control system.
}
