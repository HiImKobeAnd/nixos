_: {
  flake.nixosModules.immich = {
    config,
    pkgs,
    ...
  }: {
    services = {
      immich = {
        enable = true;
        hostName = "photos.home.hiimkobeand.net";
      };
    };
  };
}
