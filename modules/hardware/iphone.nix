{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		services.usbmuxd.enable = true;
	};
}
