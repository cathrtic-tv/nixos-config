{ config, pkgs, ... }:

{
  # -- Packages.
  environment.systemPackages = [
    pkgs.godot # FOSS. 2D and 3D game engine.
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
      # Added in /systems/__common/software.nix.
#       "org.kde.kate" # Verified. FOSS. Basic code editor.

      "com.vscodium.codium" # Verified. FOSS. Community-driven distribution of VSCode.
      "com.usebottles.bottles" # Verified. FOSS. Runs Windows software on Linux.
    ];
  };
}
