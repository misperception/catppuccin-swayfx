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
    font: 11pt "${config.catppuccin-swayfx.font.name}";
    color: ${getColor "text"};
    background: transparent;
  }
  #outer-box {
    background-color: ${getColor "crust"};
    border: 3px solid ${getColor "surface0"};
    border-radius: 0.7em;
  }
  #input {
    margin: 1em 3em;
    background: ${getColor "mantle"};
    border-radius: 0.7em;
  }
  #input:focus{
    background: ${getColor "surface0"};
    outline: none;
  }
  #entry {
    margin: 0.4em 1em;
    background: ${getColor "mantle"};
    border-radius: 0.7em;
    cursor: pointer;
  }
  #entry * {
    margin: 0.2em 0.5em;
  }
  #entry:focus, #entry:hover {
    border: 3px solid ${getColor "surface0"};
    outline: none;
  }
  #window {
    animation: fade 0.2s ease-in-out;
  }
''
