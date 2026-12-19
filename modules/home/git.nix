{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      alias = {
        # modules/foo.nix is a scratch file that must never be committed; unstage it if present (git runs ! aliases from the repo root)
        acp = "!f() { git add -A && { [ ! -e modules/foo.nix ] || git reset -q -- modules/foo.nix; } && git commit -m \"$1\" && git push; }; f";
        prune-gone = "!git branch -vv | awk '/: gone]/{print $1}' | xargs git branch -d";
        cane = "commit --amend --no-edit";
        pfwl = "push --force-with-lease";
        s = "status";
        d = "diff";
        as = "!f() { git add -A && git status; }; f";
        ds = "diff --staged";
        ad = "!f() { git add -A && git diff --staged; }; f";
      };
      init = {
        defaultBranch = "main";
      };
      core = {
        editor = "nixCats";
        autocrlf = "input";
      };
      user = {
        email = "parkerbedlan@gmail.com";
        name = "Parker Bedlan";
      };
      push.autoSetupRemote = true;
    };
    # https://mynixos.com/home-manager/option/programs.git.delta.enable
    # https://github.com/dandavison/delta
    # delta.enable = true;
  };
}
