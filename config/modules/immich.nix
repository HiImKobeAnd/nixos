_: {
  flake.nixosModules.immich = {
    config,
    pkgs,
    ...
  }: {
    services = {
      immich = {
        enable = true;
        host = "photos.home.hiimkobeand.net";
      };
    };
  };
}
