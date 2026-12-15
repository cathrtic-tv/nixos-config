{ config, pkgs, ... }:

{
    imports = [
        ./hardware-configuration.nix
        ../../modules/hardware/cpu-amd
        ../../modules/hardware/gpu-nvidia
        ../../modules/software
    ];

    networking.hostName = "dandere";

    swapDevices = [
        {
            device = "/var/lib/swapfile";
            options = [ "discard" ];
            size = builtins.floor ((32 * 1024) * 1.5); # 48 GiB.
        }
    ];
}
