{ pkgs, inputs, ... }:
{
  home.packages = with pkgs; [
    neovim
    btop
    cava
    fastfetch
    onlyoffice-desktopeditors
    zed-editor
    snapshot
    obs-studio
    brave-origin
    mpv
    file-roller
    wl-clipboard
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    hyprpicker
    (tesseract.override {
      enableLanguages = [
        "eng"
        "hin"
      ];
    })
    imagemagick
    yad
    libnotify
    img2pdf           # convert to pdf
    poppler-utils     # convert to pdf
    pandoc            # convert to pdf
    wkhtmltopdf       # convert to pdf
    zenity
    coreutils
    zbar
    wf-recorder
    swayosd
    vesktop
    gnome-calculator
    gnome-calendar
    tmux
    pywalfox-native
    gnome-boxes
    steam-run
    jdk25
    polkit_gnome
    scrcpy
    gnome-disk-utility
    pavucontrol
    obsidian
    tldr
    papirus-folders
    papirus-icon-theme
    librewolf-bin
    gedit
    lazygit
    dragon-drop
    fd
    fzf
    jq
    tree
    curl
    kitty
    foot
    gedit
    qimgv
    zoom-us
    quickshell
    ffmpeg
    file
    which
    unzip
    zip
    satty
    grim
    slurp
    brightnessctl
    matugen
    wvkbd
    vscodium
    dux-gop
    dux-calendar
    ddcutil
    tree-sitter
    gnutar
    rustup
    localsend
    mpvpaper
    tauon
    wtype
    rofimoji




  ];
}
