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
          sunbird = {
            anonymise-file-names.enable = true;
            bigger-stream-preview.enable = true;
            clear-urls.enable = true;
            fakenitro.enable = true;
            hide-composer-buttons.enable = true;
            native-titlebar.enable = true;
            no-ads.enable = true;
            no-telemetry.enable = true;
            taptap.enable = true;
          };
        };
      };
    };
  };
}
