{ ... }:
{
	flake.modules.nixos.desktop = { config, lib, ... }: {
		services.howdy = {
			enable = true;
			settings = {
				video.device_path = "/dev/video2";
				core.no_confirmation = true;
				video.capture_successful = false;
				video.dark_threshold = 95;
			};
		};
		services.linux-enable-ir-emitter.enable = true;
		services.gnome.gnome-keyring.enable = true;
		security = {
			sudo-rs = {
				enable = true;
				wheelNeedsPassword = false;
			};

			polkit.enable = true;
			rtkit.enable = true;

			pam.services =
				let
					howdyPam = {
						control = lib.mkForce "sufficient";
						modulePath = "${config.services.howdy.package}/lib/security/pam_howdy.so";
						order = 110;
					};
				in
				{
					sudo.rules.auth.howdy = howdyPam;
					login.rules.auth.howdy = howdyPam;
					quickshell.rules.auth.howdy = howdyPam;
					"polkit-1".rules.auth.howdy = howdyPam;
					login.enableGnomeKeyring = true;
				};
		};
	};
}
