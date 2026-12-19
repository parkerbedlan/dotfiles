{
  pkgs,
  ...
}:
{
  services.xserver.displayManager.sessionCommands = ''
    # Start sxhkd for keybindings (handles repeat properly)
    ${pkgs.sxhkd}/bin/sxhkd -c ${pkgs.writeText "sxhkdrc" ''
      ctrl + space
        rofi -show drun -sorting-method fzf -drun-match-fields name
    ''} &

    (sleep 2 && ((sleep 5 && wmctrl -r "LibreWolf" -t 0) & (sleep 2 && wmctrl -r "ghostty" -t 1) & (librewolf & wmctrl -s 3 && ghostty -e bash -c 'just home; exec bash'))) &

    # t3code on workspace 7 (Dev Tools); wmctrl -t is 0-indexed. Matches window title "T3 Code..."
    (t3code-desktop & sleep 10 && wmctrl -r "T3 Code" -t 6) &

    xfconf-query -c xfce4-desktop -p /backdrop/single-workspace-number -t int -s 0 -n
    xfconf-query -c xfce4-desktop -p /backdrop/single-workspace-mode -t bool -s true -n
    #1e1e2e background
    xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitoreDP-1/workspace0/rgba1 -t double -t double -t double -t double -s 0.117647 -s 0.117647 -s 0.180392 -s 1.000000 -n
    xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitoreDP-1/workspace0/rgba2 -r
    xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitoreDP-1/workspace0/backdrop-cycle-enable -t bool -s false -n
    xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitoreDP-1/workspace0/color-style -t int -s 0 -n
  '';
}
