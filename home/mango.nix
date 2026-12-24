{ config, lib, ... }:
let 
  dir = "${config.home.homeDirectory}/grv-dots/config/mango";

  files = [
  "autostart.conf"
  "config.conf"
  "env.conf"
  "keybinds.conf"
  "monitors.conf"
  "rules.conf"
  ];
in
{
  wayland.windowManager.mango.enable = true;
  # xdg.configFile."mango" = {
  #   source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/grv-dots/config/mango";
  # };
  #
  xdg.configFile = lib.listToAttrs (map (f:
      lib.nameValuePair "mango/${f}" {
          source = config.lib.file.mkOutOfStoreSymlink "${dir}/${f}";
        }
      ) files);
}
 
