{ ... }:
{
	flake.modules.homeManager.desktop = { pkgs, ... }: {
		dconf.settings = {
			"org/gnome/desktop/interface" = {
				color-scheme = "prefer-dark";
			};
		};
		gtk = {
			enable = true;
			theme = {
				name = "Adwaita-dark";
				package = pkgs.gnome-themes-extra;
			};
			iconTheme = {
				name = "Adwaita";
				package = pkgs.adwaita-icon-theme;
			};
		};
		qt = {
			enable = true;
			platformTheme.name = "adwaita";
			style = {
				name = "adwaita-dark";
				package = pkgs.adwaita-qt;
			};
		};
		home.sessionVariables.GTK_THEME = "Adwaita:dark";
	};
}
