{ config, inputs, lib, pkgs, ... } :

{
    imports = [
        ./configs/starship.nix
        ./configs/nvim/nvim.nix
        ./configs/helix.nix
        ./configs/niri/niri.nix
        ./configs/ghostty.nix
        ./configs/nushell.nix
        ./configs/zellij/zellij.nix
        ./configs/rex.nix
        ./configs/hex.nix
        ./configs/agents/agents.nix
    ];


    home = {
        username = "rajveer";
        homeDirectory = "/home/rajveer";
        enableNixpkgsReleaseCheck = false;

        packages = with pkgs; [
            inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
            bat
            brightnessctl
            devenv
            exfatprogs
            fd
            fzf
            gh
            git
            git-lfs
            hunk
            jujutsu
            mission-center
            mpv
            noctalia
            obsidian
            onlyoffice-desktopeditors
            opencode
            pavucontrol
            pcmanfm
            podman-desktop
            qbittorrent
            ripgrep
            thunderbird
            tor-browser
            xwayland-satellite
            zed-editor-fhs
            zellij
            inputs.nixbox.packages.${pkgs.stdenv.hostPlatform.system}.nixbox-nightly # github:SINGH-RAJVEER/nixbox
            inputs.nixbox.packages.${pkgs.stdenv.hostPlatform.system}.nixbox-tui-nightly # github:SINGH-RAJVEER/nixbox
            inputs.noxi.packages.${pkgs.stdenv.hostPlatform.system}.noxi # github:SINGH-RAJVEER/noxi
            inputs.nix-t3code.packages.${pkgs.stdenv.hostPlatform.system}.t3code # github:limwa/nix-t3code
            inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default # github:oxcl/nix-flake-helium-browser
            inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code # github:numtide/llm-agents.nix
            inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.codex # github:numtide/llm-agents.nix
            inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.antigravity-cli # github:numtide/llm-agents.nix
            easyeffects
            papers
            inputs.nixbox.packages.${pkgs.stdenv.hostPlatform.system}.nixbox-cli-nightly # github:SINGH-RAJVEER/nixbox
            inputs.sonora.packages.${pkgs.stdenv.hostPlatform.system}.sonora # github:sonorahq/sonora
			inputs.ardia.packages.${pkgs.stdenv.hostPlatform.system}.default # github:ardia-browser/ardia
        ];
        sessionVariables = {
            RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
            GTK_THEME = "Adwaita:dark";
        };
        stateVersion = "26.05";
    };

    dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

    gtk = {
        enable = true;
        theme = {
            name = "Adwaita-dark";
            package = pkgs.gnome-themes-extra;
        };
        iconTheme = {
            name = "Adwaita";
            package = pkgs.adwaita-icon-theme;
        };
    };

    qt = {
        enable = true;
        platformTheme.name = "adwaita";
        style = {
            name = "adwaita-dark";
            package = pkgs.adwaita-qt;
        };
    };

    xdg = {
        mimeApps = {
            enable = true;
            defaultApplications = let
                browser = "zen-beta.desktop";
            in lib.mkForce {
                "application/xhtml+xml" = browser;
                "application/xml" = browser;
                "text/html" = browser;
                "text/xml" = browser;
                "x-scheme-handler/http" = browser;
                "x-scheme-handler/https" = browser;
				"application/pdf" = "org.gnome.Papers.desktop";
				"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = "onlyoffice-desktopeditors.desktop";
				"application/vnd.openxmlformats-officedocument.wordprocessingml.document" = "onlyoffice-desktopeditors.desktop";
				"application/vnd.openxmlformats-officedocument.presentationml.presentation" = "onlyoffice-desktopeditors.desktop";
            };
        };
        desktopEntries.factorio = {
            name = "Factorio";
            exec = "/home/rajveer/Games/Factorio/launch-factorio.sh";
            icon = "/home/rajveer/Games/Factorio/data/core/graphics/factorio-icon.png";
            terminal = false;
            type = "Application";
            categories = [ "Game" ];
        };
    };

    programs = {
        zoxide = {
            enable = true;
            enableNushellIntegration = true;
        };

        carapace = {
            enable = true;
            enableNushellIntegration = true;
        };

        direnv = {
            enable = true;
            nix-direnv.enable = true;
            enableNushellIntegration = true;
        };

        git = {
            enable = true;
            settings.credential."https://github.com".helper = "!gh auth git-credential";
        };
    };
}
