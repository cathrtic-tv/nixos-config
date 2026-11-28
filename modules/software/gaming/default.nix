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
    pkgs.vulkan-tools # Provides vulkaninfo command.
    pkgs.mangohud # Vulkan performance overlay. https://wiki.archlinux.org/title/MangoHud.
    pkgs.prismlauncher # Minecraft launcher.
  ];

  # -- Flatpak packages.
  services.flatpak = {
    packages = [
    ];
  };

  # -- Steam.
  programs.gamescope.enable = true; # SteamOS window management.
  programs.steam = {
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
  programs.gamemode.enable = true; # Gaming optimisations. https://wiki.archlinux.org/title/GameMode.
}
