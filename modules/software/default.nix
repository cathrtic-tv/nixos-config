{ config, pkgs, ... }:

{
    imports = [
        ./ai-models
        ./creative
        ./development
        ./gaming
        ./internet
        ./office
        ./peripherals
        ./recording
        ./remote-desktop
    ];
}
