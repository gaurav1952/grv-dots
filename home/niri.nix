{config, lib, ...}:
let 
  dir = "${config.home.homeDirectory}/grv-dots/config/niri";

  files = [
  "config.kdl"
  "keybinds.kdl"
  "layerrule.kdl"
  "windowrule.kdl"
  ];
in
{
  # xdg.configFile.niri = {
  #   source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/grv-dots/config/niri";
  # };
  #
  xdg.configFile = lib.listToAttrs(map (f:
  lib.nameValuePair "niri/${f}" {
      source = config.lib.file.mkOutOfStoreSymlink "${dir}/${f}";
    }
    ) files);

}
