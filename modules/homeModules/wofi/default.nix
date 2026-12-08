{self, ...}: {
  flake.homeModules.catppuccin-swayfx = {
    config,
    lib,
    ...
  }: {
    options.catppuccin-swayfx.wofi = {
      enable = lib.mkOption {
        default = true;
        description = "Enable the Wofi program launcher";
        type = lib.types.bool;
      };
    };
    config = lib.mkIf (config.catppuccin-swayfx.enable
      && config.catppuccin-swayfx.wofi.enable) {
      programs.wofi = {
        enable = true;
        settings = {
          allow_images = true;
          width = "25%";
          single_click = true;
          dynamic_lines = true;
          insensitive = true;
          hide_scroll = true;
          allow_markup = true;
          exec_search = true;
          prompt = "search...";
          key_expand = "Tab";
        };
        style = import ./_style.nix {
          palette = self.lib.palette;
          inherit config;
        };
      };
    };
  };
}
