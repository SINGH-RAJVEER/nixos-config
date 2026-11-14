# Managed by nixbox. Do not edit by hand.
{ inputs, pkgs, ... }:
{
	environment.systemPackages = [
		# nixbox:packages:start
		# nixbox:packages:end
		# nixbox:flake-packages:start
		inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-fork # github:SINGH-RAJVEER/niri
		# nixbox:flake-packages:end
	];
}
