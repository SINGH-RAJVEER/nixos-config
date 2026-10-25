{ ... }:
{
	flake.modules.nixos.desktop = { config, pkgs, ... }: {
		services.displayManager = {
			gdm.enable = true;
			defaultSession = "niri";
			autoLogin.user = "rajveer";
			autoLogin.enable = false;
		};
		services.xserver = {
			enable = true;
			excludePackages = [ pkgs.xterm ];
			desktopManager.xterm.enable = false;
			videoDrivers = [
				"amdgpu"
				"nvidia"
			];
			xkb.layout = "us";
		};
		programs.niri.enable = true;
		environment = {
			sessionVariables = {
				XDG_CURRENT_DESKTOP = "niri";
				XDG_SESSION_TYPE = "wayland";
				WLR_NO_HARDWARE_CURSORS = "1";
				NIXOS_OZONE_WL = "1";
			};
		};
	};
	flake.modules.homeManager.desktop =
		{ pkgs, ... }:

		{
			xdg.configFile."niri/config.kdl".source = ../../assets/niri/config.kdl;
		};
}
