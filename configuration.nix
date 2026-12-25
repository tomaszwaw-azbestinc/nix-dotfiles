# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

let
  Biyori = import ./Biyori.nix { inherit pkgs; };
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = false;
  boot.lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      configurationLimit = 4;
        measuredBoot = {
          enable = true;
          pcrs = [ 4 7 ];
          };
    };
  systemIdentity = {
  	enable =true;
  	pcr15 = "4397853d5bc82dc830d30be8055b8c17505f3a5fc8908314e23047f9c26e1894";
  };
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "MarcinAzbest"; # Define your hostname.
  programs.bash.interactiveShellInit = ''
  printf "%s %s \e[38;5;33m%s\e[0m\n\n" "$(date '+%a %e %b')" "$(date '+%H:%M:%S')" "$(hostname)"
  '';

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  nixpkgs.config.allowUnfree = true;

  # Set your time zone.
  time.timeZone = "Europe/Warsaw";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "pl_PL.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    keyMap = "pl";
    useXkbConfig = false; # use xkb.options in tty.
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;


  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  documentation.nixos.enable = false;

  services.xserver.excludePackages = [ pkgs.xterm ];

  environment.gnome.excludePackages = (with pkgs; [
    epiphany
    gnome-text-editor
    showtime
    gnome-tour
    gnome-system-monitor
    yelp
  ]);


  programs.dconf.profiles.user.databases = [
  	{
  		settings = {
  			"org/gnome/desktop/interface" = {
  				color-scheme = "prefer-dark";
  			};
  			"org/gnome/shell/extensions/dash-to-dock" = {
  				custom-background-color = true;
  				background-color = "rgb(27,27,27)";
  				dock-fixed = true;
  				dock-position = "LEFT";
  				
  			};
  		};
  	}
  ];

  programs.appimage = {
  	enable = true;
  	binfmt = true;
  };

  # Configure keymap in X11
  services.xserver.xkb.layout = "pl";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.tomaszw = {
    isNormalUser = true;
    extraGroups = [ "wheel" "gamemode" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
  
    ];
  };

nix.settings.experimental-features = [ "nix-command" "flakes"];

  # programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
 environment.systemPackages = with pkgs; [
   #vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
   wget
   tree
   brave-origin
   fastfetch
   micro-with-wl-clipboard
   gnome-tweaks
   spotify
   keepassxc
   btop
   nextcloud-client
   qbittorrent
   qadwaitadecorations
   qadwaitadecorations-qt6
   qgnomeplatform
   qgnomeplatform-qt6
   gnomeExtensions.dash-to-dock
   gnomeExtensions.appindicator
   vesktop
   yaru-theme
   mpv
   git
   mangohud
   sbctl
   gamemode
   gnomeExtensions.gamemode-shell-extension
   libreoffice
   signal-desktop
   Biyori
 ];

 programs.thunderbird.enable = true;

 programs.steam = {
 	enable = true;
 	extraCompatPackages = with pkgs; [ proton-ge-bin ];
 };

 qt = {
 	enable = true;
 	platformTheme = "gnome";
 	style = "adwaita-dark";
 };

 environment.etc."gamemode.ini".source = ./config/gamemode/gamemode.ini;


  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}

