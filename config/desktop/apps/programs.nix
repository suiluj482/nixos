{ config, pkgs, home, paths, ...}:

{
  nixpkgs.config.element-web.conf = {
    show_labs_settings = true;
    default_theme = "dark";
  };

  services = {
    gvfs.enable = true;
    avahi.enable = true;
  };


  # virtualisation.virtualbox.host.enable = true;
  environment.systemPackages = [ pkgs.vagrant ];

  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };
} //
home {

  home = {
    file = {
      ".config/librewolf/librewolf/profiles.ini" = {
        text = 
        ''
        [Profile0]
        Name=main
        IsRelative=0
        Path=${paths.data}/browser/firefox/main
        Default=1

        [Profile1]
        Name=banking
        IsRelative=0
        Path=${paths.data}/browser/firefox/banking
        Default=0

        [Profile2]
        Name=drm
        IsRelative=0
        Path=${paths.data}/browser/firefox/drm
        Default=0


        [Profile3]
        Name=template
        IsRelative=0
        Path=${paths.data}/browser/firefox/template
        Default=0

        [General]
        StartWithLastProfile=1
        Version=2
        '';
      };
    };

    packages = with pkgs; [
      #browser
      librewolf
      (pkgs.makeDesktopItem {
        name = "firewolf";
        exec = "librewolf";
        desktopName = "firewolf";
        categories = [ "Utility" ];
        terminal = false;
        icon = "librewolf";
      })
      (pkgs.makeDesktopItem {
        name = "wolf";
        exec = "librewolf";
        desktopName = "wolf";
        categories = [ "Utility" ];
        terminal = false;
        icon = "librewolf";
      })
      (pkgs.makeDesktopItem {
        name = "bankingFirefox";
        exec = "librewolf -no-remote -P banking";
        startupWMClass = "bankingFirefox";
        desktopName = "bankingFirefox";
        categories = [ "Utility" ];
        terminal = false;
        icon = "librewolf";
      })
      (pkgs.makeDesktopItem {
        name = "drmFirefox";
        exec = "librewolf -no-remote -P drm";
        startupWMClass = "drmFirefox";
        desktopName = "drmFirefox";
        categories = [ "Utility" ];
        terminal = false;
        icon = "librewolf";
      })
      # brave

      # Uni
      # zotero
      zoom-us
      onlyoffice-desktopeditors
      
      #Basics
      thunderbird
      protonmail-desktop
      obsidian
      libreoffice
      pdfarranger
      # zettlr
      showtime # image viewer
      gnome-sound-recorder # recorder
      nautilus # file browser
      evince # pdf viewer
      gnome-disk-utility

      #security, sync, backup
      keepassxc
      # bitwarden-desktop
      ente-auth
      # nextcloud-client

      #sozial
      stable.element-desktop
      signal-desktop
      # spotify
      legcord

      gimp
      xournalpp
      typst

      # kicad
      unityhub
      # bambu-studio

      #editors
      # jetbrains.idea-community

      # util
    ];
  };
}