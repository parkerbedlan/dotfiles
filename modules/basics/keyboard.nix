{ ... }:
{
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
    # options = "caps:swapescape";
  };
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          capslock = "esc";
          esc = "capslock";
          # layer(control) rather than a plain "leftcontrol" remap, so keyd knows
          # Ctrl is held and the [control+meta] composite layer below can fire
          # when Alt is used as Ctrl (keyd warns about the plain remap).
          leftalt = "layer(control)";
        };
        meta = {
          backspace = "C-backspace";
          left = "C-left";
          right = "C-right";
        };
      };
      # The meta layer above turns Super+Left/Right into Ctrl+Left/Right, which
      # swallows xfwm4's <Primary><Super>Left/Right tiling shortcuts (xfce.nix).
      # This composite layer (must come after its constituent layers, hence
      # extraConfig) passes Ctrl+Super+Left/Right through untouched.
      extraConfig = ''
        [control+meta]
        left = C-M-left
        right = C-M-right
      '';
    };
  };
}
