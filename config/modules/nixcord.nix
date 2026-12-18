{inputs, ...}: {
  flake.nixosModules.nixcord = {...}: {
    imports = [
      inputs.nixcord.nixosModules.nixcord
    ];
    programs.nixcord = {
      enable = true;
      discord.electron.enable = false;
      vesktop.enable = true;
      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };

      user = "hiimkobeand";
      config = {
        themeLinks = [
          "https://raw.githubusercontent.com/Costeer/Gruvbox-Material-Themes/refs/heads/main/Discord%20Theme/materialgruvbox-2.theme.css"
        ];
        plugins = {
          fakeNitro = {
            enable = true;
            enableStreamQualityBypass = true;
          };
          messageClickActions.enable = true;
          shikiCodeblocks.enable = true;
          volumeBooster.enable = true;
          dearrow.enable = true;
          dearrow.hideButton = true;
          clearUrls.enable = true;
          webScreenShareFixes.enable = true;
        };
      };
    };
  };
}
