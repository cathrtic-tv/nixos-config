{ config, pkgs, ... }:

{
  # -- Packages.
  environment.systemPackages = [
    pkgs.blender # FOSS. 3D modeling, animating, rendering, and editing.
    pkgs.davinci-resolve # Proprietary. Free video editing, and post-production.
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
      "org.kde.krita" # Verified. FOSS. 2D painting and animating.
      "org.inkscape.Inkscape" # Verified. FOSS. Vector graphics editor.
      "org.fontforge.FontForge" # Unverified. FOSS. Font editor.
    ];
  };
}
