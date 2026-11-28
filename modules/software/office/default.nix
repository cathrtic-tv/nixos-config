{ config, pkgs, ... }:

{
  # -- Packages.
  environment.systemPackages = [
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
      # Added in /systems/__common/software.nix.
#       "org.keepassxc.KeePassXC" # Verified. FOSS. Local password manager.

      "md.obsidian.Obsidian" # Verified. Proprietary. Note taking and knowledge base management.
      "org.libreoffice.LibreOffice" # Verified. FOSS. Office apps suite.
    ];
  };
}
