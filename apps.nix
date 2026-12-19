{ pkgs, pkgs-unstable, ... }: {
  environment.systemPackages = [

    # apps

    ## general
    pkgs.kdePackages.dolphin
    pkgs.qdiskinfo
    pkgs.hyprpaper
    pkgs.brave
    pkgs.kdePackages.kate
    pkgs.kdePackages.ark
    
    pkgs-unstable.discord
    
    ## system
    pkgs.grimblast
    pkgs.fuzzel
    pkgs-unstable.noctalia
    pkgs.btop
    pkgs.fastfetch

    ## ctl
    pkgs.brightnessctl
    pkgs.playerctl

    # dev

    ## language
    pkgs.nodejs
    pkgs.pnpm
    pkgs.rustup
    pkgs.uv

    ## apps
    pkgs.git
    pkgs.neovim
    pkgs.vscode
    pkgs.kitty
    pkgs.claude-code
    pkgs.rizin
    pkgs.tcpdump
    pkgs.wget
    pkgs.unzip
    pkgs.unrar
    pkgs.yt-dlp

    ## gaming
    pkgs.wineWow64Packages.stable
    pkgs.winetricks
    pkgs.umu-launcher
    pkgs.atlauncher 
    
  ];

  # other apps
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
  };

  programs.gamemode.enable = true;

  # fonts and emojis
  fonts = {
    packages = [
      pkgs.noto-fonts
      pkgs.noto-fonts-cjk-sans
      pkgs.noto-fonts-cjk-serif
      pkgs.noto-fonts-color-emoji
      pkgs.liberation_ttf
      pkgs.dejavu_fonts
      pkgs.nerd-fonts.jetbrains-mono
    ];
  };


}