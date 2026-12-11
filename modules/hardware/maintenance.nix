{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		services.fwupd.enable = true;
		services.smartd.enable = true;
	};
}
