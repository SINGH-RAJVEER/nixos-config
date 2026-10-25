{ ... }:
{
	flake.modules.homeManager.desktop = { lib, ... }: {
		xdg = {
			mimeApps = {
				enable = true;
				defaultApplications =
					let
						browser = "zen-beta.desktop";
					in
					lib.mkForce {
						"application/xhtml+xml" = browser;
						"application/xml" = browser;
						"text/html" = browser;
						"text/xml" = browser;
						"x-scheme-handler/http" = browser;
						"x-scheme-handler/https" = browser;
						"application/pdf" = "onlyoffice-desktopeditors.desktop";
						"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" =
							"onlyoffice-desktopeditors.desktop";
						"application/vnd.openxmlformats-officedocument.wordprocessingml.document" =
							"onlyoffice-desktopeditors.desktop";
						"application/vnd.openxmlformats-officedocument.presentationml.presentation" =
							"onlyoffice-desktopeditors.desktop";
					};
			};
			desktopEntries.factorio = {
				name = "Factorio";
				exec = "/home/rajveer/Games/Factorio/launch-factorio.sh";
				icon = "/home/rajveer/Games/Factorio/data/core/graphics/factorio-icon.png";
				terminal = false;
				type = "Application";
				categories = [ "Game" ];
			};
		};
	};
}
