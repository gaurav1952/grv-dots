{ config, ... }:
{
  # xdg.configFile."kitty/kitty.conf".source = ../config/kitty/kitty.conf;
  # home.file."kitty/kitty.conf".source = ../config/kitty/kitty.conf;
  # xdg.configFile."kitty" = {
  #   source = ../config/kitty;
  #   recursive = true;
  # };

  # xdg.configFile."kitty" ={
  #     source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/grv-dots/config/kitty";
  #   } ;
  xdg.configFile = {
   "kitty/kitty.conf".source =
      config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/grv-dots/config/kitty/config.jsonc";
  };
}
