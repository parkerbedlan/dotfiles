{ lib, pkgs, ... }:

{
  # T3 Code binds ctrl+d to terminal.split while a terminal is focused, which
  # swallows the shell's EOF (exit). Deleting that entry from keybindings.json
  # does NOT work: the app merges its defaults back in for any command the file
  # doesn't mention. A command is only dropped from the defaults when the file
  # has its own entry for it, so we rebind terminal.split to a different key.
  # The file is app-managed (written/migrated by T3 Code), so rather than a
  # read-only home.file symlink we patch it in place on every switch.
  home.activation.t3codeKeybindings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    f="$HOME/.t3/userdata/keybindings.json"
    if [ -f "$f" ]; then
      tmp="$(mktemp)"
      ${pkgs.jq}/bin/jq '
        if any(.[]; .command == "terminal.split")
        then map(if .command == "terminal.split" and .key == "mod+d" then .key = "mod+alt+d" else . end)
        else . + [{ key: "mod+alt+d", command: "terminal.split", when: "terminalFocus" }]
        end' "$f" > "$tmp" \
        && ! cmp -s "$tmp" "$f" && cat "$tmp" > "$f"
      rm -f "$tmp"
    fi
  '';
}
