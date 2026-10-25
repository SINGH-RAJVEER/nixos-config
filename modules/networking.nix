{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		services.tailscale.enable = true;
		networking = {
			hostName = "nixos";
			firewall.enable = true;
			networkmanager.enable = true;
		};
	};
}
