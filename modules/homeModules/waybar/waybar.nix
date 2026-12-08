{self, ...}: {
  flake.homeModules.catppuccin-swayfx = {
    lib,
    config,
    ...
  }: {
    options.catppuccin-swayfx.waybar = {
      enable = lib.mkOption {
        default = true;
        description = "Enable Waybar";
        type = lib.types.bool;
      };
    };
    config =
      lib.mkIf (config.catppuccin-swayfx.enable
        && config.catppuccin-swayfx.waybar.enable)
      (lib.mkMerge [
        (lib.mkIf ((lib.hasAttr "catppuccin" config) && config.catppuccin.enable) {catppuccin.waybar.enable = false;})
        {
          services.playerctld.enable = true;

          programs.waybar = {
            enable = true;
            settings = {
              mainBar = {
                layer = "top";
                position = "top";
                height = 40;
                spacing = 15;
                margin = "20 20 0 20";

                modules-left = ["image#user" "sway/workspaces" "sway/window"];
                modules-center = ["clock"];
                modules-right = ["group/stats" "mpris" "group/misc" "tray"];

                "group/stats" = {
                  orientation = "inherit";
                  modules = ["cpu" "memory"];
                };

                "group/misc" = {
                  orientation = "inherit";
                  modules = ["wireplumber"];
                };

                "image#user" = {
                  path = "${config.home.homeDirectory}/.face";
                  size = 24;
                  interval = 5;
                };

                "sway/workspaces" = {
                  format = "{name}";
                };

                "sway/window" = {
                  icon = true;
                  icon-size = 16;
                  tooltip = false;
                  max-length = 30;
                };

                "clock" = {
                  format = "{:%H:%M}";
                  tooltip-format = "{:%a. %d %b}";
                };

                "cpu" = {
                  interval = 2;
                  format = "  {usage}%";
                };

                "memory" = {
                  interval = 2;
                  format = "  {percentage}%";
                };

                "wireplumber" = {
                  format = "{icon} {volume}%";
                  format-muted = "  0%";
                  format-icons = [" " " " " "];
                };

                "tray" = {
                  spacing = 10;
                };

                "mpris" = let
                  format-base = "{player_icon}  <b>{artist}</b> {title}";
                in {
                  format = format-base + " {position} / {length}";
                  format-paused = format-base + " {status_icon}";
                  player-icons = {
                    default = "";
                    spotify = "";
                  };
                  status-icons.paused = "";
                  ignored-players = ["firefox"];
                  interval = 1;
                };
              };
            };
            style = import ./_style.nix {
              palette = self.lib.palette;
              inherit config;
            };
          };
        }
      ]);
  };
}
