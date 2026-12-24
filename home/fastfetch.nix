{ config, ... }:

{
  # xdg.configFile."kitty/kitty.conf".source = ../config/kitty/kitty.conf;
  # home.file."kitty/kitty.conf".source = ../config/kitty/kitty.conf;
  # xdg.configFile."fastfetch" = {
  #   source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/grv-dots/config/fastfetch";
  # };

  xdg.configFile = {
      "fastfetch/config.jsonc".source = 
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/grv-dots/config/fastfetch/config.jsonc";

      "fastfetch/config_legacy.jsonc".source = 
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/grv-dots/config/fastfetch/config_legacy.jsonc";

      "fastfetch/post_morden_distro.jsonc".source = 
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/grv-dots/config/fastfetch/post_morden_distro.jsonc";
    };
}
