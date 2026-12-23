{
  config,
  pkgs,
  lib,
  ...
}:
{
  home.username = "g4ur4v";
  home.homeDirectory = "/home/g4ur4v";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  programs.pywal.enable = true;

  services.kdeconnect = {
      enable = true;
      indicator = true;

    };

  imports = [
    ./home/fish.nix
    ./home/packages.nix
    ./home/kitty.nix
    ./home/nvim.nix
    ./home/direnv.nix
    ./home/fastfetch.nix
    ./home/git.nix
    # ./home/vicinae.nix
    ./home/mango.nix
    ./home/noctalia.nix
    ./home/misc.nix
    ./home/rofi.nix
    ./home/scripts.nix
    ./home/niri.nix
    ./home/lsps.nix
    ./home/luciole.nix
  ];

  home.sessionVariables.NIXOS_OZONE_WL = "1";

  home.pointerCursor = {
    enable = true;
    
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  dconf.settings."org/gnome/desktop/interface" = {
    cursor-theme = "Bibata-Modern-Classic";
    cursor-size = 24;
  };

  home.packages = [
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.nerd-fonts.symbols-only   # fallback glyphs
  ];
  fonts.fontconfig.enable = true;
}
