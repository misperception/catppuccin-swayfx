{lib, ...}: {
  options.flake.lib = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.anything;
    default = {};
  };
  config.flake.lib = {
    flavors = ["latte" "frappe" "macchiato" "mocha"];
    accents = ["rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach" "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender"];
  };
}
