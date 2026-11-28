{ config, pkgs, ... }:

{
  imports = [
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
