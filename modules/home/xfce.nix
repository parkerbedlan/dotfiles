{ pkgs, ... }:
{
  home.file = {
    ".config/xfce4/terminal/accels.scm".text = ''
      (gtk_accel_path "<Actions>/terminal-window/paste" "<Primary>v")
      (gtk_accel_path "<Actions>/terminal-window/next-tab" "<Primary>Tab")
      (gtk_accel_path "<Actions>/terminal-window/prev-tab" "<Primary><Shift>ISO_Left_Tab")
    '';
    # https://github.com/catppuccin/xfce4-terminal
    ".local/share/xfce4/terminal/colorschemes/catppuccin-mocha.theme".text = ''
      [Scheme]
      Name=Catppuccin-Mocha
      ColorCursor=#f5e0dc
      ColorCursorForeground=#11111b
      ColorCursorUseDefault=FALSE
      ColorForeground=#cdd6f4
      ColorBackground=#1e1e2e
      ColorSelectionBackground=#585b70
      ColorSelection=#cdd6f4
      ColorSelectionUseDefault=FALSE
      TabActivityColor=#fab387
      ColorPalette=#45475a;#f38ba8;#a6e3a1;#f9e2af;#89b4fa;#f5c2e7;#94e2d5;#bac2de;#585b70;#f38ba8;#a6e3a1;#f9e2af;#89b4fa;#f5c2e7;#94e2d5;#a6adc8
    '';
  };

  xfconf.settings = {
    xfce4-terminal = {
      "misc-show-unsafe-paste-dialog" = false;
      # stylix didn't work for some reason so did it manually with https://github.com/catppuccin/xfce4-terminal
      "color-use-theme" = "Catppuccin-Mocha";
      "misc-maximize-default" = true;
    };
    # vim ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-keyboard-shortcuts.xml
    xfce4-keyboard-shortcuts = {
      "commands/custom/<Super>1" = "wmctrl -s 0";
      "commands/custom/<Super>2" = "wmctrl -s 1";
      "commands/custom/<Super>3" = "wmctrl -s 2";
      "commands/custom/<Super>4" = "wmctrl -s 3";
      "commands/custom/<Super>5" = "wmctrl -s 4";
      "commands/custom/<Super>6" = "wmctrl -s 5";
      "commands/custom/<Super>7" = "wmctrl -s 6";
      "commands/custom/<Super>8" = "wmctrl -s 7";
      "commands/custom/<Super>9" = "wmctrl -s 8";
      "commands/custom/<Super>0" = "wmctrl -s 9";
      "xfwm4/custom/<Shift><Super>Left" = "move_window_to_monitor_left_key";
      "xfwm4/custom/<Shift><Super>Down" = "move_window_to_monitor_down_key";
      "xfwm4/custom/<Shift><Super>Right" = "move_window_to_monitor_right_key";
      "xfwm4/custom/<Shift><Super>Up" = "move_window_to_monitor_up_key";
      # xfwm4 honors only ONE shortcut per action, so the others for
      # cycle_windows_key must be removed (null = xfconf-query -r) or they can win.
      # <Alt>Tab is useless anyway since keyd maps left alt to ctrl.
      "xfwm4/custom/<Super>Tab" = "cycle_windows_key";
      "xfwm4/custom/<Primary>Up" = null;
      "xfwm4/custom/<Alt>Tab" = null;
      # "commands/custom/<Super>L" = "xfce4-screensaver-command --lock";
      "commands/custom/<Super>Q" = "xfce4-screensaver-command --lock";
      # "xfwm4/custom/<Primary>F4" = "close_window_key";
      "xfwm4/custom/<Primary><Super>Q" = "close_window_key";
      "xfwm4/custom/<Primary><Super>F" = "maximize_window_key";
      "xfwm4/custom/<Primary><Super>Left" = "tile_left_key";
      "xfwm4/custom/<Primary><Super>Right" = "tile_right_key";
      # xfwm4 only honors ONE shortcut per action (the others are silently ignored),
      # so remove the stock numpad ones that were competing with the two above.
      # null = xfconf-query -r
      "xfwm4/custom/<Super>KP_Left" = null;
      "xfwm4/custom/<Super>KP_Right" = null;
    };
    xfwm4 = {
      "general/workspace_count" = 10;
      "general/workspace_names" = [
        # 1
        "Browser"
        # 2
        "Terminal"
        # 3
        "Messaging"
        # 4
        "Notes"
        # 5
        "Video Call"
        # 6
        "Music"
        # 7
        "Dev Tools"
        # 8
        "Workspace 8"
        # 9
        "Workspace 9"
        # 0
        "Gamer"
      ];
      "general/activate_action" = "switch";
      "general/easy_click" = "none";
    };
    # vim ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml
    xfce4-panel = {
      # don't use the bottom panel, only the top one
      "panels" = [ 1 ];
    };
    xsettings = {
      "Gtk/ApplicationPreferDarkTheme" = 1;
    };
  };
}
