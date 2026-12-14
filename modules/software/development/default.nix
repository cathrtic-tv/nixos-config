{ config, pkgs, ... }:

{
  # -- Packages.
  environment.systemPackages = [
    pkgs.godot # FOSS. 2D and 3D game engine.
    pkgs.nodejs_26 # FOSS. JavaScript runtime, and package manager.
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
      "org.kde.kate" # Verified. FOSS. Basic code editor.
      "com.vscodium.codium" # Verified. FOSS. Community-driven distribution of VSCode.
      "com.usebottles.bottles" # Verified. FOSS. Runs Windows software on Linux.
    ];
  };
}
