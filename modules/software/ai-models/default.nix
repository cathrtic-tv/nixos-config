{ config, pkgs, ... }:

{
    # -- Packages.
    environment.systemPackages = [
        pkgs.opencode # FOSS. Terminal based AI coding agent.
        # pkgs.handy # FOSS. Speech to text.
    ];

    # -- Flatpak packages.
    services.flatpak = {
        packages = [ ];
    };

    # -- Ollama
    services.ollama = {
        # FOSS. Runs AI models locally.
        enable = true;
        package = pkgs.ollama-cuda;
        models = "/mnt/storage_software/ollama";
    };
}
