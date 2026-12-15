{ config, pkgs, ... }:

{
    # -- User configs.
    users.users = {
        "cathie" = {
            extraGroups = [ "video" ]; # Needed for OBS virtual camera.
        };
    };

    # -- Packages.
    environment.systemPackages = [
        pkgs.obs-studio-plugins.obs-vkcapture # Needed for non-Flatpak OBSVkCapture captures.
    ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [
            "com.obsproject.Studio" # Verified. FOSS. Recording and live streaming.
            "com.obsproject.Studio.Plugin.OBSVkCapture" # FOSS. Vulkan/OpenGL app captures.
            "com.obsproject.Studio.Plugin.PipeWireAudioCapture" # FOSS. PipeWire audio captures.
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
