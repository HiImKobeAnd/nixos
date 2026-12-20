{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.desktopConfiguration = {
    pkgs,
    lib,
    ...
  }: {
    imports = [
      # System
      self.nixosModules.desktopHardware
      self.nixosModules.keyboard-rebinds
      self.nixosModules.default-locale
      self.nixosModules.default-fonts
      self.nixosModules.controllers
      self.nixosModules.nvidia
      self.nixosModules.scx-scheduler

      # Terminal
      self.nixosModules.basic-terminal-tools
      self.nixosModules.terminal
      self.nixosModules.nix-tools
      self.nixosModules.fish
      self.nixosModules.git
      self.nixosModules.comma

      # Services
      self.nixosModules.syncthing
      self.nixosModules.flatpak

      # Applications
      self.nixosModules.hyprland
      self.nixosModules.waydroid
      self.nixosModules.steam
      self.nixosModules.minecraft
      self.nixosModules.games
      self.nixosModules.hobby-applications
      self.nixosModules.obs-studio
      self.nixosModules.learning
      self.nixosModules.nixcord
      self.nixosModules.nvf
      self.nixosModules.helium
      self.nixosModules.docker
      self.nixosModules.tailscale
      self.nixosModules.deploy-rs
      inputs.sops-nix.nixosModules.sops
      self.hjemModules.desktop
      inputs.eh.nixosModules.default
    ];

    environment.systemPackages = with pkgs; [
      opencode
      thunderbird
      vlc
      libreoffice
      inputs.kopuz.packages.${pkgs.stdenv.hostPlatform.system}.default
      freecad
      sunshine
      rusty-path-of-building
      antigravity-hub
    ];

    programs.eh.enable = true;

    services.sunshine = {
      enable = true;
      openFirewall = true;
      capSysAdmin = true;
      autoStart = false;
    };

    networking.firewall.allowedTCPPorts = [62212];

    # Secrets
    sops = {
      defaultSopsFile = ../../../secrets/secrets.yaml;
      defaultSopsFormat = "yaml";
      age.keyFile = "/home/hiimkobeand/.config/sops/age/keys.txt";
    };

    # Japanese input
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        waylandFrontend = true;
        addons = with pkgs; [fcitx5-mozc fcitx5-gtk];
      };
    };
    time.hardwareClockInLocalTime = true;

    environment.sessionVariables = {
      QT_IM_MODULE = "fcitx";
      GTK_IM_MODULE = "fcitx";
      XMODIFIERS = "@im=fcitx";
      MANPAGER = "nvim +Man!";
    };

    nixpkgs = {
      overlays = [
        (final: prev: let
          # millenniumPrPkgs = import inputs.nixpkgs-pr-538226 {
          #   system = prev.stdenv.hostPlatform.system;
          #   inherit (prev) config;
          # };
        in {
          # pnpm_10_29_2 = final.pnpm_10;
          # electron_40 = final.electron_41;
          # steam = millenniumPrPkgs.steamWithMillennium;
        })
      ];
      config.permittedInsecurePackages = [
        "firefox-esr-140-bin-unwrapped-140.17.0esr"
      ];
      config.allowUnfree = true;
    };

    # Sound
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    # Bluetooth
    hardware.bluetooth.enable = true;

    # Networking
    networking.hostName = "hiimkobeand";
    networking.networkmanager.enable = true;
    systemd.services.NetworkManager-wait-online.enable = false;

    # User
    users.users.hiimkobeand = {
      isNormalUser = true;
      description = "Kobe Andersen";
      extraGroups = [
        "networkmanager"
        "wheel"
        "libvirtd"
        "docker"
        "podman"
        "i2c" # For backlight control
      ];
    };

    # For backlight control
    services.udev.extraRules = let
      bash = "${pkgs.bash}/bin/bash";
      ddcciDev = "NVIDIA i2c adapter 5 at 1:00.0";
      ddcciNode = "sys/bus/i2c/devices/i2c-14/new_device";
    in ''
      SUBSYSTEM=="i2c", ACTION=="add", ATTR{name}=="${ddcciDev}", RUN+="${bash} -c 'sleep 30; printf ddcci\ 0x37 > ${ddcciNode}'"
    '';
    hardware.i2c.enable = true;

    virtualisation.libvirtd.enable = true;
    virtualisation.libvirtd.onBoot = "ignore";
    systemd.services.libvirtd = {
      after = ["graphical.target"];
      wantedBy = lib.mkForce ["graphical.target"];
    };

    # Nixpkgs
    nix.settings = {
      substituters = [
        "https://nix-community.cachix.org"
        "https://noctalia.cachix.org"
        "https://kopuz.cachix.org"
      ];
      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "kopuz.cachix.org-1:J2X3AnAYhKTJW5S3aCLoA1ckonQXVNZMQvhZA0YAufw="
      ];
    };

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    system.stateVersion = "24.05";
  };
}
