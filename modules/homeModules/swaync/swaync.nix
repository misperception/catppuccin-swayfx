{self, ...}: {
  flake.homeModules.catppuccin-swayfx = {
    lib,
    config,
    ...
  }: {
    options.catppuccin-swayfx.swaync = {
      enable = lib.mkOption {
        default = true;
        description = "Enable the SwayNC notification daemon";
        type = lib.types.bool;
      };
    };
    config = lib.mkIf (config.catppuccin-swayfx.enable && config.catppuccin-swayfx.swaync.enable) (
      lib.mkMerge [
        (lib.mkIf ((lib.hasAttr "catppuccin" config) && config.catppuccin.enable) {catppuccin.swaync.enable = false;})
        {
          services.swaync = {
            enable = true;
            style = import ./_style.nix {
              palette = self.lib.palette;
              inherit config;
            };
            settings = {
              ignore-gtk-theme = true;
              positionX = "center";
              control-center-positionX = "right";
              notification-window-width = 400;
              notification-window-height = 200;
              notification-2fa-action = false;
              layer-shell-cover-screen = false;
              notification-inline-replies = true;
              widgets = [
                "title"
                "mpris"
                "inhibitors"
                "notifications"
              ];
              widget-config = {
                mpris = {
                  autohide = true;
                };
              };
            };
          };
        }
      ]
    );
  };
}
