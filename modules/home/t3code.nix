{ lib, pkgs, ... }:

{
  # T3 Code binds ctrl+d to terminal.split while a terminal is focused, which
  # swallows the shell's EOF (exit). keybindings.json is written and migrated by
  # the app itself, so a read-only home.file symlink would fight it. Instead,
  # strip that one binding on every switch (idempotent, no-op if absent or the
  # file doesn't exist yet).
  home.activation.t3codeKeybindings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    f="$HOME/.t3/userdata/keybindings.json"
    if [ -f "$f" ] && ${pkgs.jq}/bin/jq -e 'any(.[]; .key == "mod+d" and .command == "terminal.split")' "$f" >/dev/null 2>&1; then
      tmp="$(mktemp)"
      ${pkgs.jq}/bin/jq 'map(select((.key == "mod+d" and .command == "terminal.split") | not))' "$f" > "$tmp" \
        && cat "$tmp" > "$f"
      rm -f "$tmp"
    fi
  '';
}
