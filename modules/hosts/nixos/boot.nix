{ ... }:
{
	flake.modules.nixos.nixos = { pkgs, ... }: {
		boot = {
			plymouth = {
				enable = true;
				theme = "cubes";
				themePackages = with pkgs; [
					(adi1090x-plymouth-themes.override {
						selected_themes = [ "cubes" ];
					})
				];
			};

			consoleLogLevel = 0;

			initrd = {
				verbose = false;
				kernelModules = [ "amdgpu" ];
			};

			loader = {
				timeout = 0;
				systemd-boot.enable = true;
				efi = {
					canTouchEfiVariables = true;
					efiSysMountPoint = "/boot";
				};
			};

			kernelParams = [
				"quiet"
				"loglevel=0"
				"boot.shell_on_fail"
				"udev.log_level=0"
				"rd.systemd.show_status=false"
				"amdgpu.sg_display=0"
				"clearcpuid=rdseed"
				"btusb.enable_autosuspend=0"
				"nvidia.NVreg_TemporaryFilePath=/var/tmp"
			];

			kernelPackages = pkgs.linuxPackages_latest;
		};
	};
}
