{ config, pkgs, ... }:

{
    fileSystems = {
        # -- Operating Systems.
        "/mnt/os_dandere-nix" = {
            device = "/dev/disk/by-uuid/28851a36-008f-45e1-bb40-75f41c22001a"; # os_d-nix.
            fsType = "ext4";
            options = [
                "nofail"
                "noatime"
            ];
        };
        "/mnt/os_dandere-endeavour" = {
            device = "/dev/disk/by-uuid/6e5a10c0-66b7-400a-98f8-4d9b7a7bade5"; # os_d-endeavou.
            fsType = "ext4";
            options = [
                "nofail"
                "noatime"
            ];
        };

        # -- Storage.
        "/mnt/storage_software" = {
            device = "/dev/disk/by-uuid/6c2e7024-2a0d-456e-82f3-48ef63b30d92"; # storage_software.
            fsType = "ext4";
            options = [
                "nofail"
                "noatime"
            ];
        };
        "/mnt/storage_data" = {
            device = "/dev/disk/by-uuid/071f6b42-bb16-4b08-be1f-ecfffcf3f916"; # storage_data.
            fsType = "ext4";
            options = [
                "nofail"
                "noatime"
            ];
        };

        # -- Archives.
        "/mnt/archive_main" = {
            device = "/dev/disk/by-uuid/176c24c6-c0d3-497d-8cfc-2c961a0f5756"; # archive_main.
            fsType = "ext4";
            options = [
                "nofail"
                "noatime"
            ];
        };
        "/mnt/archive_ext-01" = {
            device = "/dev/disk/by-uuid/4434100B3410031A"; # archive_ext-01
            fsType = "ntfs-3g";
            options = [
                "nofail"
                "noatime"
                "uid=1000"
                "gid=100"
                "umask=0022"
            ];
        };
        "/mnt/archive_ext-02" = {
            device = "/dev/disk/by-uuid/B4AA1A0DAA19CD2C"; # archive_ext-02
            fsType = "ntfs-3g";
            options = [
                "nofail"
                "noatime"
                "uid=1000"
                "gid=100"
                "umask=0022"
            ];
        };

        # -- Backups.
        "/mnt/backups_ext-01" = {
            device = "/dev/disk/by-uuid/08EE1386EE136B68"; # backups_ext-01
            fsType = "ntfs-3g";
            options = [
                "nofail"
                "noatime"
                "uid=1000"
                "gid=100"
                "umask=0022"
            ];
        };
        "/mnt/backups_ext-02" = {
            device = "/dev/disk/by-uuid/8A849FA6849F92F5"; # backups_ext-02
            fsType = "ntfs-3g";
            options = [
                "nofail"
                "noatime"
                "uid=1000"
                "gid=100"
                "umask=0022"
            ];
        };
    };
}
