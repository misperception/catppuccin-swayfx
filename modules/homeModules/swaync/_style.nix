{
  palette,
  config,
}: let
  getColor = color: palette.${config.catppuccin-swayfx.flavor}.${color}.hex;
in ''
  @keyframes fade {
    from {opacity: 0;}
    to {opacity: 1;}
  }
  * {
    font-family: '${config.catppuccin-swayfx.font.name}', monospace;
    background-color: transparent;
  }
  .notification {
    background-color: ${getColor "crust"};
    border-color: ${getColor "surface0"};
    border-width: 3px;
    transition: background-color 0.2s, border-color 0.2s;
    * {
        border-radius: 6px;
    }
  }
  .notification:hover,
  .notification:focus {
    background-color: ${getColor "mantle"};
    border-color: ${getColor config.catppuccin-swayfx.accent};
  }
  .notification-default-action:hover,
  .notification-default-action:focus {
    background-color: transparent;
  }
  .notification-default-action:hover .time,
  .notification-default-action:focus .time {
    color: transparent
  }
  .notification-action {
    background-color: ${getColor "mantle"};
    transition: background-color 0.2s;
  }
  .notification-action:hover {
    background-color: ${getColor "mantle"};
  }
  .notification-action button {
    color: ${getColor "text"};
  }
  .close-button {
    background-color: transparent;
    color: ${getColor "text"};
    transition: color 0.2s;
  }
  .close-button:hover {
    color: ${getColor config.catppuccin-swayfx.accent};
  }
  .body,
  .summary {
    color: ${getColor "text"};
    font-size: 11pt;
    margin-left: 15pt;
  }
  .time {
    color: ${getColor "subtext0"};
    font-size: 10pt;
    margin-right: 10pt;
    transition: color 0.2s;
  }
  .summary {
    font-weight: bold;
    margin-bottom: 10pt;
  }
  .image {
    margin-left: 10pt;
  }
  /* Control center */
  .control-center {
    background-color: ${getColor "crust"};
    margin: 30px 20px 30px 0px;
    border-radius: 8px;
    border: 3px solid ${getColor "surface0"};
    box-shadow: 5px 0px 10px 5px rgba(0, 0, 0, 0.5);
    animation: fade 0.2s ease-in-out;
  }
  .control-center-list-placeholder {
    opacity: 0;
  }
  .widget-title {
    color: ${getColor "text"};
    font-size: 12pt;
    font-weight: bold;
  }
  .widget-title button {
    color: ${getColor "text"};
    border-radius: 6px;
    background-color: ${getColor "mantle"};
    transition: background-color 0.2s, opacity 0.5s;
    margin-right: 10px;
  }
  .widget-title button:disabled {
    opacity: 0;
  }
  .widget-title button:hover {
    background-color: ${getColor "surface0"}
  }
  /* Music player */
  .widget-mpris {
    color: ${getColor "text"};
  }
  .widget-mpris > box > button {
    color: ${getColor "text"};
    background-color: ${getColor "mantle"};
    margin-top: 6.5em;
    margin-bottom: 6.5em;
    transition: opacity 0.2s, background-color 0.2s;
  }
  .widget-mpris > box > button:hover {
    background-color: ${getColor "surface0"};
  }
  .widget-mpris > box > button:disabled {
    opacity: 0;
  }
  .widget-mpris > box {
    margin-left: 10px;
    margin-right: 10px;
  }
  .widget-mpris-player {
    background-color: ${getColor "crust"};
  }
  .mpris-overlay {
    color: ${getColor "text"};
  }
  .mpris-overlay button {
    margin-top: 10px;
    color: ${getColor "text"};
    border-radius: 100px;
    transition: background-color 0.2s;
  }
  .mpris-overlay button:hover {
    background-color: ${getColor "crust"};
  }
''
