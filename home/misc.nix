{ config, ... }:

  let
    browser = "brave-origin";

    iconDir = "${config.home.homeDirectory}/.icons";

    mkWebApp = {name, genericName, url, icon, categories}: {
     inherit name genericName categories;

     exec = "${browser} --app=${url}  %U";
     icon = "${iconDir}/${icon}.png";
     terminal = false;
    };
  in
{
   xdg.desktopEntries = {
    whatsapp = mkWebApp {
      name = "Whatsapp";
      genericName = "Messeging";
      url = "https://web.whatsapp.com/";
      icon = "whatsapp";
      categories = ["Network" "InstantMessaging"];
    };
    keep = mkWebApp {
      name = "Keep";
      genericName = "Notes";
      url = "https://keep.google.com";
      icon = "keep";
      categories = ["Utility" "X-Notes" "X-Tasks"];
    };
   };

   programs.nix-search-tv = {
    enable = true;

        settings = {
          indexes = [
            "nixpkgs"
            "nixos"
            "home-manager"
            "nur"
            "noogle"
          ];
        };
    };
}
