{ ... }:
{
	flake.modules.nixos.nixos = { config, pkgs, ... }: {
		hardware = {
			enableAllFirmware = true;

			graphics = {
				enable = true;
				enable32Bit = true;
				extraPackages = [ pkgs.rocmPackages.clr.icd ];
			};

			nvidia = {
				modesetting.enable = true;
				open = true;
				package = config.boot.kernelPackages.nvidiaPackages.stable;

				prime = {
					offload = {
						enable = true;
						enableOffloadCmd = true;
					};

					amdgpuBusId = "PCI:66:0:0";
					nvidiaBusId = "PCI:65:0:0";
				};

				powerManagement.enable = true;
				powerManagement.finegrained = true;
			};

			bluetooth = {
				enable = true;
				powerOnBoot = false;
				settings = {
					General = {
						Experimental = true;
						FastConnectable = true;
						ControllerMode = "dual";
					};
				};
			};
		};
	};
}
