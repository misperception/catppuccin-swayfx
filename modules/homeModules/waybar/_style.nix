{
  palette,
  config,
}: let
  getColor = color: palette.${config.catppuccin-swayfx.flavor}.${color}.hex;
in ''
  * {
    border: none;
    background: none;
    font: 13pt "${config.catppuccin-swayfx.font.name}", monospace;
    color: ${getColor "text"};
  }
  .modules-left,
  .modules-center,
  #mpris,
  tooltip,
  #tray menu,
  #tray,
  #stats,
  #misc {
    background: ${getColor "crust"};
    border-radius: 0.5em;
    padding: 0 0.8em;
  }

  .modules-center {
    font-size: 15pt;
  }
  #workspaces button {
    padding: 0;
    background: ${getColor "mantle"};
    margin: 0.5em 0.3em;
    border-radius: 0.5em;
  }
  #workspaces button.focused {
    background: ${getColor "base"};
  }
  #workspaces button.focused label {
    color: ${getColor config.catppuccin-swayfx.accent};
  }
  #workspaces button:hover {
    background: ${getColor config.catppuccin-swayfx.accent};
  }
  #workspaces button:hover label {
    color: ${getColor "base"};
  }
  #stats *,
  #misc *,
  #mpris *{
    padding: 0 0.4em;
  }
  #stats label{
    color: ${getColor "sapphire"};
  }
  #mpris {
    color: ${getColor "blue"};
  }
  #misc label{
    color: ${getColor "mauve"};
  }
''
