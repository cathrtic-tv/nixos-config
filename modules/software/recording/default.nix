{ config, pkgs, ... }:

{
    # -- User configs.
    users.users = {
        "cathie" = {
            extraGroups = [ "video" ]; # Needed for OBS virtual camera.
        };
    };

    # -- Packages.
    environment.systemPackages = [ ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [ ];
    };

    # -- OBS.
    programs.obs-studio = {
        # FOSS. Recording and live streaming.
        enable = true;
        package = (
            pkgs.obs-studio.override {
                cudaSupport = true;
            }
        );
        plugins = [
            pkgs.obs-studio-plugins.obs-vkcapture # FOSS. Vulkan/OpenGL app captures.
            pkgs.obs-studio-plugins.obs-pipewire-audio-capture # FOSS. PipeWire audio captures.
        ];
    };

    # -- OBS virtual camera.
    boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
    boot.kernelModules = [ "v4l2loopback" ];
    boot.extraModprobeConfig = ''
        options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
    '';
    security.polkit.enable = true;
}
