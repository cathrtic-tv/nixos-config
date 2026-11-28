{ config, pkgs, ... }:

{
  nix.gc = { # Run manually using: $ nix-store --gc.
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  nix.optimise = { # Run manually using: $ nix-store --optimise.
    automatic = true;
    dates = [ "weekly" ];
  };

  nix.settings.auto-optimise-store = true; # Optimize the store every build.
}
