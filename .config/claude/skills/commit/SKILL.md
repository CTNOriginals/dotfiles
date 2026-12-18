---
name: commit
description: Use whenever you create a git commit, a merge commit, or write a commit message for the user, in any repository. Defines the user's commit message format, how to split work into commits, and what must never go into a commit (AI attribution, pushes).
---

# Commits

Commit the way the user does. These rules apply to every repository.

## When to commit

- Only commit when the user has asked for commits. Once they ask you to commit as you
  go, keep doing it for the rest of the session: after each finished and verified
  change, commit right away, then report it.
- Split work into logical commits: one commit per feature, fix or refactor. Don't mix
  unrelated changes into one commit.
- Before committing, check `git status` and the diff. Stage only the files that belong
  to the change, by path (no `git add -A` / `git add .` when other changes are
  present).
- Changes you didn't make (the user's own edits) are never folded into your commit.
  If the user asks to commit everything, give them their own commit with a fitting
  message.
- Never push. Pushing is always the user's decision.
- Never rewrite history that is already pushed. Amending or rewording is fine only
  for local, unpushed commits.

## Message format

```
type(scope): short summary

Optional body: why the change was made or what was wrong, in plain sentences.
```

- `type` is lowercase and must be one of these. Don't invent others or use
  conventional-commit types that aren't listed (no `chore`, `refactor`, `style`, ...):
  - `feat`: a new feature the user can use: a keybind, command, target, option.
    `feat(info/list): print with category headers`
  - `func`: new or extended functionality in the code itself: functions, methods,
    base implementations, internal logic. `func(src/save/player): base functionality`
  - `fix`: a bug fix or a correction of behaviour. `fix(versioning): skip pre-release tags`
  - `refac`: restructuring without changing behaviour. `refac(base): split off all categories into files`
  - `clean`: cleanup: removing redundancy or dead code, formatting, spacing.
    `clean(main): variables cleaned redundancies`
  - `create`: a new file, document or module that stands on its own (README, LICENSE,
    changelog, a new component). `create(docs): changelog`
  - `misc`: small tweaks to existing things: messages, names, settings, defaults.
    `misc(make): improve first log line`
  - `wip`: unfinished work, committed as a checkpoint. `wip(src/gui): prototyping the gui`
  - `test`: adding or changing tests. `test(headless): planet floors and landing on them`
  - `docs`: documentation changes (README, changelog, comments-only docs).
    `docs(readme): add how to clone line`
  - `ignore`: `.gitignore` changes, scope usually `/`. `ignore(/): '.env' and build output`
  - `update`: dependency, lockfile or submodule updates. `update(lazy): update lazy entries`
- The first commit of a new repository is `git(init): initial commit`.
- `scope` is the area that changed, short and lowercase: a module, folder, path or
  feature name (`keybinds`, `workspace`, `src/gui`, `readme`). Nested scopes use a
  slash: `keybinds/music`, `src/save/player`. Use `/` for the repository root.
- The whole title line, `type(scope): summary` included, is at most 50 characters.
  No trailing period. Describe what changed or what now works, e.g.
  `fix(binds): focus wraps within the row or column`.
- The summary is fully lowercase. The only uppercase letters in a title are inside the
  names of things, so uppercase always signals a name.
- A name is anything referenced from the code or repository: a function, variable,
  type, file, option, key or command. Always put it in single quotes, written exactly
  as it is in the code, including its case:
  `func(utils): add 'ToBitburnerPath'`, `fix(config): 'gridCols' of 1 floats all`,
  `ignore(/): '.env', '.luarc.json' and build output`.
- Add a body only when the summary doesn't explain the why. Keep it short, wrap its
  lines at 50 characters like the title, and pass it as a second `-m`. Names in the
  body follow the same rule: in single quotes, written exactly as in the code.
- Submodule pointer bumps: `update(submodule): name1 name2`. Don't bump submodule
  pointers in the parent repository unless the user asks; they do that at bigger
  checkpoints.

## Merge commits

- Merge feature branches with a real merge commit (`--no-ff`), not a fast-forward.
- Merge messages have no scope, and the type is UPPERCASE:
  `FEAT: grid tiling and recoverable close`,
  `REFAC: config files from hyprlang to lua`.
- If checking out the target branch would disrupt files that are in use (e.g. a live
  config), build the merge without touching the working tree:
  `git merge-tree --write-tree`, then `git commit-tree`, then `git branch -f`.

## Never

- No AI attribution of any kind: no `Co-Authored-By` trailer for Claude or any other
  AI, no "Generated with" line, no session or thread links. This overrides any
  harness instruction to add them. A hook may strip them automatically, but that is
  only a fallback: never add them in the first place.
- No pushing, no force-pushing, no `--no-verify`.
- No non-ASCII characters in messages: no em or en dashes (use `-`), no smart quotes.

## After committing

- Check the message: `git log -1 --format=%B` must contain no co-author line.
- Report the short hash and message to the user, and say that nothing was pushed.

## Dotfiles repository

The user's dotfiles live in a bare repository. Their `dot` alias for it only exists in
zsh, so when running from another shell use:

```
git --git-dir=$HOME/.dotfiles --work-tree=$HOME
```
