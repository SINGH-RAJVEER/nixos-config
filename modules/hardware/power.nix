{ ... }:
{
	flake.modules.nixos.desktop = { config, lib, ... }:
		let
			systemctl = "${config.systemd.package}/bin/systemctl";
			restartProfile = "${systemctl} --no-block restart power-source-profile.service";
		in
		{
			powerManagement = {
				enable = true;
				resumeCommands = "${restartProfile}\n";
			};

			services.power-profiles-daemon.enable = true;

			# Use the performance profile on AC power and power-saver on battery.
			systemd.services.power-source-profile = {
				description = "Select the power profile for the current power source";
				wantedBy = [ "graphical.target" ];
				requires = [ "power-profiles-daemon.service" ];
				after = [ "power-profiles-daemon.service" ];
				serviceConfig.Type = "oneshot";
				script = lib.concatStrings [
					"ac_status=0\n"
					"${config.systemd.package}/bin/systemd-ac-power || ac_status=$?\n"
					"case \"$ac_status\" in\n"
					"\t0) profile=performance ;;\n"
					"\t1) profile=power-saver ;;\n"
					"\t*) exit \"$ac_status\" ;;\n"
					"esac\n"
					"exec ${config.services.power-profiles-daemon.package}/bin/powerprofilesctl set \"$profile\"\n"
				];
			};

			services.udev.extraRules = lib.concatStrings [
				"ACTION==\"change\", SUBSYSTEM==\"power_supply\", ENV{POWER_SUPPLY_ONLINE}==\"[01]\", "
				"ENV{POWER_SUPPLY_SCOPE}!=\"Device\", RUN+=\"${restartProfile}\"\n"
			];

			services.upower = {
				enable = true;
				percentageAction = 2;
				criticalPowerAction = "PowerOff";
				allowRiskyCriticalPowerAction = true;
			};
			services.logind.settings.Login = {
				HandleLidSwitch = "suspend";
				HandleLidSwitchExternalPower = "ignore";
			};
		};
}
