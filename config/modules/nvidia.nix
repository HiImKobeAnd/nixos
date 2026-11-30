_: {
  flake.nixosModules.nvidia = {config, ...}: {
    hardware = {
      graphics.enable = true;
      graphics.enable32Bit = true;
      nvidia = {
        modesetting.enable = true;
        open = false;
        nvidiaSettings = true;

        powerManagement.enable = true;
        powerManagement.finegrained = false;

        package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
          version = "595.112.07";
          sha256_64bit = "sha256-Gjjs1Tii2mIypzMBhAY69Z6fyUbJCMylVb0HkJhIufA=";
          sha256_aarch64 = "sha256-7qQuOKX9xS/wpKa+bEOqsS2euJjJu182vl+6UU6bxR0=";
          openSha256 = "sha256-nQnXGCcvo4i7eGaVft3Xc9dRUPPH0v9Zi87cfI4i/Ys=";
          settingsSha256 = "sha256-2bWSou/9J3EojhSRXBol/+yGGu2XZ6EuCptb5qXHM14=";
          persistencedSha256 = "sha256-cGMEUXN7WPu822zZDLTSu6Owj8VXG4PNmhe9oKqMMKI=";
        };
      };
    };
    services.xserver.videoDrivers = ["nvidia"];
    powerManagement.enable = true;
    boot.kernelParams = [
      "NVreg_UseKernelSuspendNotifiers=1"
    ];
  };
}
