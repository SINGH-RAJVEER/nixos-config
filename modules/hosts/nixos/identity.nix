{ ... }:
{
	flake.modules.nixos.nixos = { ... }: {
		time.timeZone = "Asia/Kolkata";
		system.stateVersion = "26.05";
	};
}
