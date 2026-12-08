{
  flake.homeModules.catppuccin-swayfx = {
    config,
    lib,
    ...
  }: {
    options.catppuccin-swayfx.awww = {
      enable = lib.mkOption {
        default = true;
        description = "Enable the AWWW Daemon (allows user to use animated wallpapers and change them with nice animations)";
        type = lib.types.bool;
      };
    };
    config = lib.mkIf (config.catppuccin-swayfx.enable
      && config.catppuccin-swayfx.awww.enable) {
      services.awww.enable = true;
    };
  };
}
