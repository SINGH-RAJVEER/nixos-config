{ ... }:
{
	flake.modules.nixos.nixos = { ... }: {
		services.automatic-timezoned.enable = true;
		system.stateVersion = "26.05";
	};
}
