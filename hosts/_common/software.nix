{ config, pkgs, ... }:

{
  # -- Packages.
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = [
    pkgs.fastfetch # FOSS. Information about the system.
    pkgs.smartmontools # FOSS. Information about drive health.
    pkgs.wl-clipboard # FOSS. Wayland clipboard utilities.
    pkgs.wget # FOSS. Download files and webpages.
    pkgs.yt-dlp # FOSS. Download audio and video from websites.

    pkgs.ffmpeg # FOSS. Record, edit, and convert audio and video files.
    pkgs.imagemagick # FOSS. Generate, edit, and convert image files.
    pkgs.mat2 # FOSS. View and remove file metadata.
    pkgs.htop
    pkgs.btop
  ];

  # -- Flatpak packages.
  services.flatpak = {
    enable = true;
    remotes = [
      { name = "flathub"; location = "https://dl.flathub.org/repo/flathub.flatpakrepo"; }
    ];

    packages = [
#       "com.github.tchx84.Flatseal" # Verified. FOSS. Flatpak permissions manager.

      "org.kde.kate" # Verified. FOSS. Basic code editor.
      "org.mozilla.firefox" # Verified. FOSS. Firefox.
      "org.keepassxc.KeePassXC" # Verified. FOSS. Local password manager.
    ];
  };

  # -- Git.
  programs.git = {
    enable = true;
#     settings.user = {
#       name  = "John Doe";
#       email = "johndoe@example.com";
#     };
  };
}
