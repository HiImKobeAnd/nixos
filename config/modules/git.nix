_: {
  flake.nixosModules.git = {pkgs, ...}: {
    environment.systemPackages = [
      pkgs.gh
      pkgs.delta
      pkgs.jujutsu
    ];
    programs.git = {
      enable = true;
      lfs.enable = true;
    };
  };
}
