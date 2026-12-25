{ config, pkgs, ... }:
{
  home.username = "tomaszw";
  home.homeDirectory = "/home/tomaszw";
  home.stateVersion = "26.05";
  programs.bash = {
  	enable = true;
  	shellAliases = {
  		nrs = "sudo nixos-rebuild switch --flake ~/nix-dotfiles#MarcinAzbest";
  	};
  	initExtra = ''
  	export PS1='\[\e[38;5;33m\]\u\[\e[0m\] w \[\e[38;5;40m\]\w\[\e[0m\] \\$ '
  	'';
  };
  dconf = {
  	enable = true;
  	settings = {
  	"org/gnome/shell" = {
  		enabled-extensions = with pkgs; [
  			gnomeExtensions.dash-to-dock.extensionUuid
  			gnomeExtensions.appindicator.extensionUuid
  			gnomeExtensions.gamemode-shell-extension.extensionUuid
  			gnomeExtensions.appimage-manager.extensionUuid
  		];
  		};
  	"org/gnome/desktop/peripherals/mouse" = {
  	  		accel-profile = "flat";
  	  	};
  	"org/gnome/desktop/wm/preferences" = {
  		button-layout = "appmenu:minimize,maximize,close";
  	};
  	"org/gnome/settings-daemon/plugins/power" = {
  		power-button-action = "interactive";
  		sleep-inactive-ac-type = "nothing";
  	};
  	"org/gnome/desktop/interface" = {
  		cursor-theme = "Yaru";
  		icon-theme = "Yaru-blue-dark";
  		gtk-theme = "Yaru-blue-dark";
  	};
  	"org/gnome/shell" = {
  		favorite-apps = ["brave-origin.desktop" "org.gnome.Calendar.desktop" "org.gnome.Music.desktop" "org.gnome.Nautilus.desktop" "org.gnome.Console.desktop" "spotify.desktop"];
  	};
  	"org/gnome/desktop/screensaver" = {
  		picture-uri = "file:///home/tomaszw/.local/share/backgrounds/2026-12-13-21-41-50-makima.png";
  	};
  	};
  };
  home.file.".config/mpv".source = ./config/mpv;
  home.file.".config/vesktop/settings/settings.json".source = ./config/vesktop/settings.json;
  home.file.".config/MangoHud".source = ./config/MangoHud;
}
