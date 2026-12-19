{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./aliases.nix
    ./bash.nix
    ./browser.nix
    ./clipman.nix
    ./git.nix
    ./obs.nix
    ./stylix.nix
    ./tmux.nix
    ./xfce.nix
    ./zoxide.nix
    ./ghostty.nix
    ./starship.nix
    ./spotify.nix
    ./t3code.nix
  ];

  options = {
    host = lib.mkOption { };
  };

  config = {
    home.username = "pk";
    home.homeDirectory = "/home/pk";

    home.stateVersion = "24.11"; # do not change

    home.packages = [
      pkgs.hello
      (pkgs.writeShellScriptBin "my-hello" ''
        echo "Hello, ${config.home.username}!"
      '')
      (pkgs.writeShellScriptBin "yt" ''
        pushd ~/Music
        yt-dlp -x --audio-format mp3 https://www.youtube.com/watch?v=$1
        popd
      '')
    ];

    home.file = {
      ".inputrc".source = ./.inputrc;

      "justfile".text = ''
        home:
          tmux has-session -t nixos 2>/dev/null || tmux new-session -d -s nixos -n vim -c ~/nixos \; \
            send-keys 'gp' Enter 'v' Enter \; \
            new-window -n git -c ~/nixos \; \
            new-window -n switch -c ~/nixos \; \
            new-window -n ai -c ~/nixos \; \
            send-keys 'nix run github:ryoppippi/nix-claude-code -- --dangerously-skip-permissions' Enter \; \
            select-window -t nixos:1
          tmux has-session -t notes 2>/dev/null || tmux new-session -d -s notes -n notes -c ~/repos/obsidian-personal \; \
            send-keys 'gp' Enter 'q obsidian & (for i in $(seq 60); do wmctrl -l | grep -q Obsidian && break; sleep 0.5; done; sleep 1; wmctrl -r Obsidian -t 3)' Enter
          tmux has-session -t vpn 2>/dev/null || tmux new-session -d -s vpn -n vpn \; \
            send-keys 'vpn_uk_2'
          tmux attach-session -t nixos
      '';

      ".ssh/config".source = ./.ssh-config;

      ".config/neovide".text = ''
        -- just putting a file here to prevent neovide from complaining
      '';
    };

    home.sessionVariables = {
      EDITOR = "nixCats";
    };

    programs.home-manager.enable = true;
  };
}
