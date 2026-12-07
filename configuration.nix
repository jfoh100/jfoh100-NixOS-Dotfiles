

{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.grub = {
	enable = true;
  	device = "nodev";
  	efiSupport = true;
  };

  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.kernelModules = [ "i915" ];
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nix"; # Define your hostname.

  networking.networkmanager.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    settings.publish = {
      "disable-publishing" = false;
      publish-addresses = true;
    };
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 5000 8008 8009 ];
    allowedUDPPorts = [ 5353 ];
  };

  services.printing = {
    enable = true;
    browsing = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };

  time.timeZone = "America/New_York";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];  
  hardware.graphics.enable = true;
 
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  users.users.Joel = {
    isNormalUser = true;
    extraGroups = [ "wheel" "video" "render" "audio" "input" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  nix.settings.trusted-users = [ "root" "Joel" ];

  programs.firefox.enable = true;

  services.picom = {
    enable = true;
    backend = "glx";
    fade = true;
  };

  services.displayManager = {
    ly = {
      enable = true;
      };
    sessionPackages = [
      ((pkgs.writeTextFile {
        name = "qtile-dummy-session";
        destination = "/share/xsessions/qtile.desktop";
        text = ''
          [Desktop Entry]
          Name=Qtile
          Comment=Custom Qtile Launcher
          Exec=${pkgs.python3.pkgs.qtile}/bin/qtile start
          Type=Application
        '';
      }).overrideAttrs (_: {
        passthru.providedSessions = [ "qtile" ];
      }))
    ];
    defaultSession = "none+qtile";  
  };

  services.xserver = {
    enable = true;
    windowManager = {
      qtile.enable = false;
      session = [
        {
          name = "qtile";
          start = ''
            ${pkgs.python3.pkgs.qtile}/bin/qtile start &
            waitPID=$!
          '';
        }
      ];
    };
    displayManager = {
      sessionCommands = ''
      (sleep 15 & xwallpaper --zoom ~/Pictures/walls/nix-wallpaper-binary-black_8k.png) &
       xset r rate 500 35 & 
      '';
      };
  };
  
  services.udisks2.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    fastfetch
    git
    ly
    wezterm
    fish
    neovim
    xwallpaper
    yazi
    rofi
    python3.pkgs.qtile
    vlc
    udisks
    alsa-utils
    feh
    playerctl
    brightnessctl
  ];

  # DO NOT CHANGE EVER
  system.stateVersion = "26.05"; # Did you read the comment?

}

