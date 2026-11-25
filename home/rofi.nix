{ config, pkgs, ... }:

{
  xdg.configFile."rofi" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/grv-dots/config/rofi";
  };

  home.packages = with pkgs; [
      ( rofi.override { plugins = [ rofi-calc ];})
      libqalculate
  ];  
}
