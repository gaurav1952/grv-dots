{ config, pkgs,  lib, ... }:
let
  dir = "${config.home.homeDirectory}/grv-dots/config/rofi";
  
  files = [
    "config.rasi"
    "theme.rasi"
  ];
in
{
  # xdg.configFile."rofi" = {
  #   source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/grv-dots/config/rofi";
  # };

  xdg.configFile =  lib.listToAttrs (map (f:
  lib.nameValuePair "rofi/${f}" {
      source = config.lib.file.mkOutOfStoreSymlink "${dir}/${f}";
    }
  )files);

  home.packages = with pkgs; [
      ( rofi.override { plugins = [ rofi-calc ];})
      libqalculate
  ];}
