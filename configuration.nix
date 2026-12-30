{ config, pkgs, lib, inputs, ... }:

{
    imports = [
        ./hardware-configuration.nix
    ];
    nix = {
        settings = {
            experimental-features = [ "nix-command" "flakes" ];
            auto-optimise-store = true;
            trusted-users = [ "@wheel" ];
            substituters = [
                "https://cache.numtide.com"
                "https://limwa.cachix.org"
                "https://nixbox.cachix.org"
                "https://noxios.cachix.org"
                "https://sonora.cachix.org"
            ];
            trusted-public-keys = [
                "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
                "limwa.cachix.org-1:W5n83EB/Sx7gd4XMc7hpSK6uDYzOd6ac8aMQ+Ye4i00="
                "nixbox.cachix.org-1:aAlStGW7Q18EIEW91Ql9Iebuu/MsyXC/WKg/TlOxn0A="
                "noxios.cachix.org-1:sDINeeBObCrgzbHv5/VcgY/hkoNHRli9j44F+fbU9LE="
                "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
            ];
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
            };
        };

        kernelParams = [
            "quiet"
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
    };

    hardware = {
        graphics = {
            enable32Bit = true;
            extraPackages = [ pkgs.rocmPackages.clr.icd ];
        };

        nvidia = {
            open = true;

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
            };
        };
    };

    services = {
        howdy = {
            enable = true;
            settings = {
                video = {
                    dark_threshold = 95;
                };
                core.no_confirmation = true;
            };
        };

        linux-enable-ir-emitter.enable = true;

        gvfs.enable = true;

        displayManager = {
            gdm.enable = true;
        };

        xserver = {
            enable = true;
            excludePackages = [ pkgs.xterm ];
            videoDrivers = [
                "amdgpu"
                "nvidia"
            ];
        };

        pipewire = {
            alsa = {
                support32Bit = true;
            };
        };

        supergfxd = {
            enable = true;
            settings = {
                mode = "Hybrid";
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
            criticalPowerAction = "PowerOff";
            allowRiskyCriticalPowerAction = true;
        };

        logind.settings.Login = {
            HandleLidSwitchExternalPower = "ignore";
        };

        keyd = {
            enable = true;
            keyboards."default" = {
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

        usbmuxd.enable = true;
        automatic-timezoned.enable = true;
        fwupd.enable = true;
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
    };
    virtualisation.podman = {
        enable = true;
        dockerCompat = true;
    };

    networking = {
        networkmanager.enable = true;
    };

    users.users.rajveer = {
        isNormalUser = true;
        description = "Rajveer Singh";
        shell = pkgs.nushell;
        linger = true;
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

        rtkit.enable = true;

        pam.services = let howdyPam = {
            control = lib.mkForce "sufficient";
            order = 110;
        }; in {
            sudo.rules.auth.howdy = howdyPam;
            login.rules.auth.howdy = howdyPam;
            quickshell.rules.auth.howdy = howdyPam;
            "polkit-1".rules.auth.howdy = howdyPam;
        };
    };

    environment.sessionVariables = {
        XDG_CURRENT_DESKTOP = "niri";
        XDG_SESSION_TYPE = "wayland";
        NIXOS_OZONE_WL = "1";
    };

    fonts.packages = with pkgs; [
        nerd-fonts._3270
    ];
    system = {
        stateVersion = "26.05";
    };
    documentation = {
        man.enable = false;
        nixos.enable = false;
    };
}
