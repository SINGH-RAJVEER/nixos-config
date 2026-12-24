{ config, pkgs, lib, inputs, ... }:

{
    imports = [
        ./hardware-configuration.nix
    ];
    nix = {
        settings = {
            experimental-features = [ "nix-command" "flakes" ];
            auto-optimise-store = true;
            trusted-users = [ "root" "@wheel" ];
            max-jobs = 3;
            cores = 6;
        };

        gc = {
            automatic = true;
            dates = "weekly";
            options = "--delete-older-than 7d";
        };
        optimise.automatic = true;
    };
    systemd.services = {

        nix-daemon.serviceConfig = {
            MemoryHigh = "9G";
            MemoryMax = "11G";
        };

        power-source-profile = {
            description = "Select the power profile for the current power source";
            wantedBy = [ "graphical.target" ];
            requires = [ "power-profiles-daemon.service" ];
            after = [ "power-profiles-daemon.service" ];
            serviceConfig.Type = "oneshot";
            script = ''
			ac_status=0
			${config.systemd.package}/bin/systemd-ac-power || ac_status=$?
			case "$ac_status" in
				0) profile=performance ;;
				1) profile=power-saver ;;
				*) exit "$ac_status" ;;
			esac
			exec ${config.services.power-profiles-daemon.package}/bin/powerprofilesctl set "$profile"
		'';
        };
    };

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

        initrd.kernelModules = [ "amdgpu" ];

        loader = {
            timeout = 0;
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
        enableContainers = true;
        tmp.cleanOnBoot = true;
    };

    zramSwap = {
        enable = true;
        algorithm = "zstd";
        memoryPercent = 50;
    };

    powerManagement = {
        enable = true;
        resumeCommands = ''
			${config.systemd.package}/bin/systemctl --no-block restart power-source-profile.service
		'';
    };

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
            powerManagement = {
                enable = true;
                finegrained = true;
            };
        };

        bluetooth = {
            enable = true;
            powerOnBoot = false;
            settings.General = {
                Experimental = true;
                FastConnectable = true;
                ControllerMode = "dual";
            };
        };
    };

    services = {
        howdy = {
            enable = true;
            settings = {
                video = {
                    device_path = "/dev/video2";
                    capture_successful = false;
                    dark_threshold = 95;
                };
                core.no_confirmation = true;
            };
        };

        linux-enable-ir-emitter.enable = true;

        gvfs.enable = true;

        udisks2.enable = true;

        displayManager = {
            gdm.enable = true;
            defaultSession = "niri";
        };

        xserver = {
            enable = true;
            excludePackages = [ pkgs.xterm ];
            desktopManager.xterm.enable = false;
            videoDrivers = [
                "amdgpu"
                "nvidia"
            ];
            xkb.layout = "us";
        };

        pipewire = {
            enable = true;
            alsa = {
                enable = true;
                support32Bit = true;
            };
            pulse.enable = true;
        };

        supergfxd = {
            enable = true;
            settings = {
                mode = "Integrated";
                vfio_enable = false;
                vfio_save = false;
                always_reboot = false;
                no_logind = true;
                logout_timeout_s = 180;
                hotplug_type = "None";
            };
        };

        upower = {
            enable = true;
            percentageAction = 2;
            criticalPowerAction = "PowerOff";
            allowRiskyCriticalPowerAction = true;
        };

        udev.extraRules = ''
			ACTION=="change", SUBSYSTEM=="power_supply", ENV{POWER_SUPPLY_ONLINE}=="[01]", ENV{POWER_SUPPLY_SCOPE}!="Device", RUN+="${config.systemd.package}/bin/systemctl --no-block restart power-source-profile.service"
		'';

        logind.settings.Login = {
            HandleLidSwitch = "suspend";
            HandleLidSwitchExternalPower = "ignore";
        };

        keyd = {
            enable = true;
            keyboards."default" = {
                ids = [ "*" ];
                settings.main = {
                    capslock = "esc";
                    esc = "capslock";
                    leftcontrol = "leftalt";
                    leftalt = "leftcontrol";
                    rightcontrol = "rightalt";
                    rightalt = "rightcontrol";
                };
            };
        };

        gnome.gnome-keyring.enable = true;

        usbmuxd.enable = true;
        automatic-timezoned.enable = true;
        fwupd.enable = true;
        power-profiles-daemon.enable = false;
        smartd.enable = true;
        tlp.enable = true;
    };

    programs = {
        niri.enable = true;

        nano.enable = false;

        appimage = {
            enable = true;
            binfmt = true;
        };

        nix-ld.enable = true;
        neovim.defaultEditor = true;
    };
    virtualisation.podman = {
        enable = true;
        dockerCompat = true;
    };

    networking = {
        hostName = "nixos";
        firewall.enable = true;
        networkmanager.enable = true;
    };

    users.users.rajveer = {
        isNormalUser = true;
        description = "Rajveer Singh";
        shell = pkgs.nushell;
        linger = true;
        autoSubUidGidRange = true;
        extraGroups = [
            "wheel" 
            "networkmanager" 
        ];
    };

    nixpkgs.config.allowUnfree = true;

    home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "bak";
        extraSpecialArgs = {
            inherit inputs;
        };
        users.rajveer = import ./home.nix;
    };

    security = {
        sudo-rs = {
            enable = true;
            wheelNeedsPassword = false;
        };

        polkit.enable = true;
        rtkit.enable = true;

        pam.services = let howdyPam = {
            control = lib.mkForce "sufficient";
            modulePath = "${config.services.howdy.package}/lib/security/pam_howdy.so";
            order = 110;
        }; in {
            sudo.rules.auth.howdy = howdyPam;
            login.rules.auth.howdy = howdyPam;
            quickshell.rules.auth.howdy = howdyPam;
            "polkit-1".rules.auth.howdy = howdyPam;
            login.enableGnomeKeyring = true;
        };
    };

    environment.sessionVariables = {
        XDG_CURRENT_DESKTOP = "niri";
        XDG_SESSION_TYPE = "wayland";
        WLR_NO_HARDWARE_CURSORS = "1";
        NIXOS_OZONE_WL = "1";
    };

    fonts.packages = with pkgs; [
        nerd-fonts._3270
    ];
    system = {
        stateVersion = "26.05";
        autoUpgrade.enable = true;
    };
    documentation = {
        man.enable = false;
        nixos.enable = false;
    };
}
