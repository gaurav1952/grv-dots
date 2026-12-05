#modules/desktop-integration.nix

{inputs, pkgs, ...}:

{

  imports = [
    inputs.luciole.nixosModules.default
  ];

#File Manger
  programs.luciole.enable = true;


# xdg portals
  xdg.portal = {
    enable = true;

    extraPortals =  [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-wlr
    ];

    config.mango = {
            default = ["gtk"];

            "org.freedesktop.impl.portal.FileChooser" = [
             "luciole"
             "gtk"
             ];

            "org.freedesktop.impl.portal.ScreenCast" = ["wlr"];
            "org.freedesktop.impl.portal.Screenshot" = ["wlr"];
            "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
      };

    wlr.settings = {
      screencast = {
        chooser_type = "dmenu";
        chooser_cmd = "${pkgs.rofi}/bin/rofi -dmenu";
      };
    };
  };

  services.gvfs.enable = true;
  services.tumbler.enable = true;
}
