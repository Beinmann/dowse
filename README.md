# dowse

An AI skill that turns a rough idea into a plan by interviewing you first. You give it one or two vague sentences ("a page where my team signs up for lunch", "a tool that lists my open browser tabs"). It asks short rounds of questions, challenges the hidden assumptions, and ends with a confirmed brief that a builder (you or an AI) can work from without coming back with questions. It writes no code unless you ask it to implement the brief when it asks.

Built for Claude Code as a skill. Inspired by [Impeccable](https://github.com/pbakaus/impeccable) (Paul Bakaus, Apache 2.0), a design skill for AI coding tools. Dowse borrows ideas, not text: interview before building, a named list of defaults the AI must refuse, deterministic checks plus an independent reviewer, and context files that later work reads.

## Why

Asked to build from a vague idea, an AI tends to fill the gaps with plausible guesses: invented users, extra features, a stack nobody chose. The result looks complete and solves a problem you did not have. Dowse moves the gaps to the front. It asks first, marks everything you did not say as inferred or assumed, and hands over a brief you have confirmed.

## Sample session

A shortened run (`personal` scale):

```
> /dowse a small command line tool to find duplicate photos

I read this as: a CLI that finds duplicate photos. I assume personal scale
(you build and use it); tell me if it is bigger. From the repo: it is empty.
This looks small, so two or three rounds.

❓ Think of the last time duplicates got in your way. What happened, and
   what should have been different?

> I merged two phone backups and had about 3000 near-identical files.

Coverage: moment of use covered; the other topics open.
Round 1 (frame):
❓ What must this not do or become?
❓ How will you know it works, at a glance?

> It must never delete anything. Success: a list of groups I can review.

Round 2:
❓ What do you use today for this, and what is wrong with it?
❓ Duplicates = byte-identical files only? (Recommended: yes, v1)
...
Challenge: "never delete" + "clean up 3000 files" conflicts unless the tool
writes a report or moves files. Riskiest assumption: byte-identical is
enough. Cheapest test: run `sha256sum` over one backup and count matches.
Keep if you use it twice in a month; drop if you still sort by hand.

Brief written to briefs/2026-12-16-duplicate-photos.md (checker clean,
builder test done).
```

## What a session looks like

1. **Orient.** It reads the current directory (and only paths you name) and tells you what it already knows, so it never asks what the files answer.
2. **One open question.** About the last time the problem happened. No suggested answer, so it can't steer you.
3. **Frame round.** Rough shape, goal, and no-gos, quickly.
4. **Deeper rounds.** 2-3 questions each with a proposed default you can accept, correct or replace, plus a coverage board showing which topics are covered. The number of rounds scales with the idea: `throwaway`, `personal` or `shared`.
5. **Challenge.** Before writing: conflicts between your wishes, whether the platform allows them, what a builder would have guessed, the riskiest assumption with its cheapest test, and a keep/drop criterion. The message ends with your decisions, each on a `❓` line, and a last line: write the brief only, or write it and implement the smallest slice. "Fine" takes all defaults.
6. **Brief.** Written to `briefs/YYYY-MM-DD-<slug>.md` (in the outer notes directory if there is one, else the project root; an earlier brief on the same idea is updated, not overwritten), checked by a script, then read by a fresh subagent that sees only the brief and lists what it still couldn't build from. Findings are folded back before you see it.
7. **Report, then stop or implement.** Your answer to the challenge message is final: the brief is written, checked and marked confirmed, with no "does it look correct?" and no second summary (only a new conflict, an unsettled decision or a question only you can answer earns another question). Brief only: the path is reported and it stops. Brief and implement: it builds the smallest slice, lists the decisions it made, and stops with a concise report if something unconsidered comes up.

Facts you didn't state are tagged `(inferred)` or `(assumed)`, and things you accepted from a proposal are listed separately from things you said.

## Install

From a fresh clone:

```bash
git clone <repo-url> dowse
cd dowse
./install.sh                    # dry run, prints the targets
./install.sh --global           # copies the skill to ~/.claude/skills/dowse
```

Or install into one project only: `./install.sh --project DIR` (copies to `DIR/.claude/skills/dowse`). Remove the global copy with `./install.sh --uninstall-global`.

Then start a new Claude Code session and run:

```
/dowse <your idea, or a path to notes>
```

Claude can start the skill when you ask for it. If it starts interviews on its own, add `disable-model-invocation: true` to the `SKILL.md` frontmatter.

## Files

| File | Job |
|---|---|
| `SKILL.md` | The flow |
| `reference/topics.md` | The coverage map: 12 topics, each with a "good enough" test and probing questions |
| `reference/defaults-to-refuse.md` | Bad habits AI shows when gathering requirements, named so they can be refused |
| `reference/brief-template.md` | The brief format |
| `reference/review.md` | The independent builder test |
| `scripts/check-brief.sh` | Deterministic brief checks: missing sections, placeholders, vague words, unverifiable criteria, unscaled keep/drop |
| `install.sh` | Installer, dry run by default |
| `examples/` | Four example briefs from test runs |

## Checking a brief yourself

```bash
scripts/check-brief.sh briefs/2026-01-01-my-idea.md
```

Exits non-zero on failures; warnings are advisory.

## Status

Early version, usable but young. It has been tested with simulated interviews at all three scales and one live run, and the flow may still change. Feedback and issues are welcome.

## License

Apache License 2.0. See [LICENSE](LICENSE).
