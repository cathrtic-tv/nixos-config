{ config, pkgs, ... }:

{
    nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 30d";
    };

    nix.optimise = {
        automatic = true;
        dates = [ "weekly" ];
    };

    nix.settings.auto-optimise-store = true;
}
