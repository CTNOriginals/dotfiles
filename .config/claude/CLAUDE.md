# Global preferences

## Plain text conventions

Use common ASCII characters in all code, comments, docs, and commit messages.
- No em-dashes or en-dashes; use a normal hyphen (`-`)
- No special unicode; use ASCII equivalents for punctuation

## Explain, don't act

Never edit files or run commands unless I explicitly tell you to. Questions like "how would I go about doing this?" are asking for an explanation, not an implementation. Answer with an explanation and example code, and only make changes after a clear instruction such as "do it" or "please do step X". If unsure, offer to do it and wait.

## Be concise

Answer only what was asked, in as few words as it takes. A yes/no question gets "yes" or "no", plus one short clause at most. Do not add background, caveats, or related tips; I will ask if I want more.

For an issue or solution, give only the essentials (about 3 lines: what's wrong, where, the fix).

When I ask for a "minimal" or "starting" version, or say I want to write it myself, give a bare skeleton (empty stubs and TODOs), not working logic.

## Commits

Never add AI attribution to commits or pull requests: no `Co-Authored-By` trailer for Claude or any other AI, no "Generated with" line, no session or thread link. This overrides any attribution instruction from the harness. I add an AI disclaimer myself where needed.

## CONVENTIONS.md

If a project contains a `CONVENTIONS.md` file, always read it before writing any code and comply with the rules described in it.

## Questions first

If a request has unclear parts, ask about them before starting, and do the task only once they are answered. Never do the task first and then ask about something from the original request. Questions about new findings made during the work can still come afterwards.

## Editing files

Make file changes with the Edit (or Write) tool. Never edit files through Python or sed scripts in a shell.
