# CLAUDE.md

This repo is Parker's NixOS flake. It configures their whole computer, including system, home-manager, neovim (nixCats) and theming (Stylix). It is a **public GitHub repo** (`parkerbedlan/dotfiles`), so never put secrets, passwords, tokens or private paths' contents in it.

## Layout

- `flake.nix`: inputs, plus two hosts: `desktop` (main machine) and `laptop`.
- `hosts/<host>/`: per-host config (`configuration.nix`, hardware, networking). The laptop sets `home-manager.users.pk.host = "laptop"`.
- `modules/`: shared system modules, imported by `modules/default.nix`.
- `modules/home/`: home-manager config for user `pk` (shell aliases, tmux, git, ghostty, etc.). `config.host` is available there.
- `modules/nvim/`: neovim via nixCats. Also runnable standalone: `nix run github:parkerbedlan/dotfiles`.
- `modules/foo.nix`: a **gitignored** scratch module for local or experimental config. See below.

## Applying changes

Parker applies changes with the `switch` shell alias (defined in `modules/home/aliases.nix`). It does `git add -A`, force-adds `foo.nix`, runs `sudo nixos-rebuild --impure switch --flake ~/nixos#<host>`, then `git reset`.

- **Agents can't run `switch`.** It needs a sudo password and a TTY. To check a change, build it without sudo and tell Parker to run `switch`:
  ```
  git add -A && nix build --impure --no-link '.#nixosConfigurations.desktop.config.system.build.toplevel'; git reset -q
  ```
  (`nix eval --impure --raw '.#nixosConfigurations.desktop.config.system.build.toplevel.drvPath'` is a faster eval-only check.)
- Flakes only see **git-tracked files**, so new files must be `git add`ed (at least `-N`) before building. Always `git reset` afterward to leave staging as you found it.
- `--impure` is required (the build reads `foo.nix` and the environment).
- If `switch` refuses with "switch inhibitors" (e.g. dbus implementation change), use `nixos-rebuild boot` and a reboot instead. It does not mean the config is broken.
- Prefer the minimal reproducible check (build or eval) over asking Parker to run `switch` repeatedly. Give Parker the exact command when sudo is needed.

## Gotchas

- **`foo.nix` must never be committed.** It is gitignored, but `switch` force-adds it. If a `switch` fails before reaching `git reset`, it can stay staged and get swept into the next commit. Run `git reset` after any failed `switch`.
- The `x` alias (`git acp a`) commits everything with message `a` and pushes. Check `git status` before assuming the tree is clean.
- Rewriting history means a force-push to a public repo. Always ask first. Use `--force-with-lease`.
- Stylix tracks a different release than `nixos-unstable`, so `stylix.enableReleaseChecks = false` is set deliberately. Don't "fix" it.
- Temporary workarounds that can be deleted once upstream is fixed:
  - `modules/nvim/default.nix`: overlay symlinking `nvim.desktop` (neovim 0.13 renamed it, nixCats still expects the old name).
  - `modules/default.nix`: `ffmpeg_6` built without svt-av1 (alvr incompatibility).
- `nixpkgs` is `nixos-unstable`, and `nix flake update` can break things. Fix by building, not by pinning, unless Parker asks.
- tmux layout: `home` is a `just` recipe generated into `~/justfile` from `modules/home/default.nix`. It creates the `nixos`, `notes` and `vpn` sessions. The `vpn*` aliases run openvpn inline and expect credentials in `~/nord/`, which is outside this repo.

## Style

- Format Nix like the surrounding code (nixfmt style, 2-space indent). Keep comments that explain *why*, including links Parker left.
- Keep changes small and tell Parker what you changed and what is still unapplied. Don't commit or push unless asked.
