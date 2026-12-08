{
  inputs,
  self,
  ...
}: {
  imports = [inputs.home-manager.flakeModules.home-manager];
  flake.homeModules.default = self.homeModules.catppuccin-swayfx;

  # Option definition
  flake.homeModules.catppuccin-swayfx = {
    lib,
    config,
    pkgs,
    ...
  }: let
    # Respect Catppuccin module values
    hasCatppuccin = builtins.hasAttr "catppuccin" config;
    catppuccinDefault = key: defaultVal:
      if hasCatppuccin && config.catppuccin.enable
      then config.catppuccin.${key}
      else defaultVal;
    packageToExecPath = pkg: "${pkg.outPath}/bin/${pkg.pname}";
    getExecName = val:
      if (!lib.types.isType lib.types.str val)
      then packageToExecPath val
      else val;
  in {
    options.catppuccin-swayfx = {
      enable = lib.mkEnableOption "Enable the Catppuccin SwayFX rice";
      flavor = lib.mkOption {
        default = catppuccinDefault "flavor" "mocha";
        description = "Flavor of Catppuccin to use for the rice.";
        type = lib.types.enum self.lib.flavors;
      };
      accent = lib.mkOption {
        default = catppuccinDefault "accent" "mauve";
        description = "Preferred Catppuccin accent.";
        type = lib.types.enum self.lib.accents;
      };
      font = {
        name = lib.mkOption {
          default = "JetBrains Mono Nerd Font";
          description = "Name of font to use in the rice.";
          type = lib.types.str;
        };
        package = lib.mkOption {
          default = pkgs.nerd-fonts.jetbrains-mono;
          description = "It is recommended to use a font from the nerd-fonts set, otherwise icons won't render properly.";
          type = lib.types.package;
        };
      };
      terminal = lib.mkOption {
        default = pkgs.kitty;
        description = "Name or package of the terminal executable to be used";
        type = lib.types.either lib.types.str lib.types.package;
        apply = getExecName;
      };
      explorer = lib.mkOption {
        default = pkgs.nautilus;
        description = "Name or package of the file explorer executable to be used";
        type = lib.types.either lib.types.str lib.types.package;
        apply = getExecName;
      };
      keyboard = {
        layout = lib.mkOption {
          default = "us";
          description = "Keyboard layout, in X keyboard layout format";
          type = lib.types.str;
        };
        variant = lib.mkOption {
          default = null;
          description = "Keyboard variant, in X keyboard variant format";
          type = lib.types.nullOr lib.types.str;
        };
        model = lib.mkOption {
          default = null;
          description = "Keyboard model";
          type = lib.types.nullOr lib.types.str;
        };
        options = lib.mkOption {
          default = null;
          description = "Keyboard options.";
          type = lib.types.nullOr lib.types.commas;
        };
      };
    };
    config = lib.mkIf config.catppuccin-swayfx.enable {
      fonts.fontconfig.enable = true;
      home.packages = [config.catppuccin-swayfx.font.package];
    };
  };
}
