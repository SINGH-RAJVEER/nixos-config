{ ... }:
{
	flake.modules.nixos.nixos = {
		virtualisation.vmVariant = { lib, ... }: {
			virtualisation = {
				memorySize = 4096;
				cores = 2;
				graphics = false;
			};

			# QEMU direct-boots with virtual disks and graphics, without the laptop's keys or PCI devices.
			boot.lanzaboote.enable = lib.mkForce false;
			boot.loader.efi.canTouchEfiVariables = lib.mkForce false;
			boot.initrd.kernelModules = lib.mkForce [ ];
			boot.kernelParams = lib.mkForce [ "console=ttyS0" ];
			services.xserver.videoDrivers = lib.mkForce [ "modesetting" ];
			hardware.nvidia.prime.offload = {
				enable = lib.mkForce false;
				enableOffloadCmd = lib.mkForce false;
			};
			hardware.nvidia.powerManagement.enable = lib.mkForce false;
			hardware.graphics.extraPackages = lib.mkForce [ ];
			services.supergfxd.enable = lib.mkForce false;
			services.linux-enable-ir-emitter.enable = lib.mkForce false;
			# The guest has no camera. Password authentication remains available.
			services.howdy.enable = lib.mkForce false;
			security.pam.services = lib.genAttrs [ "sudo" "login" "quickshell" "polkit-1" ] (_: {
				rules.auth.howdy.enable = lib.mkForce false;
			});
		};
	};
}
