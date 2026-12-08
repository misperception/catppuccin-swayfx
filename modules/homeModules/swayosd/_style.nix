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
  window#osd {
    border-radius: 0.5em;
    border: 3px solid ${getColor "surface0"};
    background: ${getColor "base"};
    animation: fade 0.2s ease-in-out;
  }
  #container {
    margin: 16px;
  }
  image,
  label {
    color: ${getColor "text"};
  }
  label {
    font-family: "${config.catppuccin-swayfx.font.name}";
  }
  progressbar {
    border-radius: 1000px;
    background: transparent;
    border: none;
  }
  progressbar:disabled,
  image:disabled {
    opacity: inherit;
  }
  trough {
    background: ${getColor "mantle"};
  }
  progress {
    background: ${getColor config.catppuccin-swayfx.accent};
  }
  progress:disabled {
    background: ${getColor "surface0"};
  }
''
