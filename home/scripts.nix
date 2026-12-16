{ config, ... }:
{
  home.file.".local/bin".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/grv-dots/config/scripts";

  home.sessionPath = [
    "${config.home.homeDirectory}/.local/bin"
  ];
}
