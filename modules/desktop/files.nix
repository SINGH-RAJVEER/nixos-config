{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		services.gvfs.enable = true;
		services.udisks2.enable = true;
	};
}
