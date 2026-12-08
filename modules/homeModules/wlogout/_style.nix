{
  palette,
  config,
}: let
  getColor = color: palette.${config.catppuccin-swayfx.flavor}.${color}.hex;
in ''
  	window {
  		background-color: transparent;
  	}

  	button {
  		border-radius: 8pt;
  		margin: 4px;
  		border: 3px solid ${getColor "surface0"};
  		font: 12pt "${config.catppuccin-swayfx.font.name}", monospace;
  		letter-spacing: -1pt;
  		color: ${getColor "text"};
  		background-color: ${getColor "mantle"};
  		background-repeat: no-repeat;
  		background-position: center;
  		background-size: 25%;
  		box-shadow: 0.3em 0.3em 10px ${getColor "crust"};
  		transition: background-color 0.2s ease-in-out;
  	}

  	button:focus, button:active, button:hover {
  		background-color: ${getColor "base"};
  		border-color: ${getColor config.catppuccin-swayfx.accent};
  		outline: none;
  	}

  	#lock {
  		background-image: url("icons/lock.png");
  	}
  	#logout {
  		background-image: url("icons/logout.png");
  	}
  	#suspend {
  		background-image: url("icons/suspend.png");
  	}
  	#hibernate {
  		background-image: url("icons/hibernate.png");
  	}
  	#shutdown {
  		background-image: url("icons/shutdown.png");
  	}
  	#reboot {
  		background-image: url("icons/reboot.png");
  	}
''
