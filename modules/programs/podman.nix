{ ... }:
{
	flake.modules.nixos.desktop = { ... }: {
		virtualisation.podman = {
			enable = true;
			dockerCompat = true;
		};
		boot.enableContainers = true;
	};
}
