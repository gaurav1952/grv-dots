{pkgs, ...}:

let
  sddmTheme = pkgs.sddm-astronaut.override {
    embeddedTheme = "black_hole";
  };
in
{

  # sddm 
  services.xserver.enable = true;

  services.displayManager.sddm = {
    enable = true;
    # wayland.enable = true;
    package = pkgs.kdePackages.sddm;
    theme = "sddm-astronaut-theme";
    extraPackages = with pkgs; [ sddm-astronaut];
  };

  environment.systemPackages = [ sddmTheme ];


 #Cosmic destkop env
 
  services.desktopManager.cosmic.enable = true;
  services.desktopManager.cosmic.xwayland.enable = true;
  services.system76-scheduler.enable = true;

  environment.cosmic.excludePackages = with pkgs; [
    cosmic-edit
    cosmic-store
    cosmic-player
    cosmic-term
    cosmic-reader
  ];
}

