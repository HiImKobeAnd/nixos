_: {
  flake.nixosModules.immich = {
    config,
    pkgs,
    ...
  }: {
    services = {
      immich = {
        enable = true;
        host = "127.0.0.1";
      };
    };
  };
}
