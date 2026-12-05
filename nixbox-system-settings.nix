# Managed by nixbox. Do not edit by hand.
{ ... }:
{
	# nixbox:settings:start
	boot.enableContainers = true;
	boot.tmp.cleanOnBoot = true;
	documentation.man.enable = false;
	documentation.nixos.enable = false;
	nix.optimise.automatic = true;
	programs.neovim.defaultEditor = true;
	services.automatic-timezoned.enable = true;
	services.fwupd.enable = true;
	services.power-profiles-daemon.enable = true;
	services.smartd.enable = true;
	system.autoUpgrade.enable = true;
	virtualisation.podman.dockerCompat = true;
	# nixbox:settings:end
}
