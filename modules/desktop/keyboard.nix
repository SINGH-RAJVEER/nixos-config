{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		services.keyd = {
			enable = true;
			keyboards = {
				"default" = {
					ids = [ "*" ];
					settings = {
						main = {
							capslock = "esc";
							esc = "capslock";
							leftcontrol = "leftalt";
							leftalt = "leftcontrol";
							rightcontrol = "rightalt";
							rightalt = "rightcontrol";
						};
					};
				};
			};
		};
	};
}
