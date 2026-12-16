# dowse

An AI skill that turns a rough idea into a plan by interviewing you first. You give it one or two vague sentences ("a page where my team signs up for lunch", "recent tabs in my palette"). It asks short rounds of questions, challenges the hidden assumptions, and ends with a confirmed brief that a builder (you or an AI) can work from without coming back with questions. It writes no code.

Built for Claude Code as a skill. Inspired by [Impeccable](https://github.com/pbakaus/impeccable) (Paul Bakaus, Apache 2.0), a design skill for AI coding tools. Dowse borrows ideas, not text: interview before building, a named list of defaults the AI must refuse, deterministic checks plus an independent reviewer, and context files that later work reads.

## What a session looks like

1. **Orient.** It reads the current directory (and only paths you name) and tells you what it already knows, so it never asks what the files answer.
2. **One open question.** About the last time the problem happened. No suggested answer, so it can't steer you.
3. **Frame round.** Rough shape, goal, and no-gos, quickly.
4. **Deeper rounds.** 2-3 questions each with a proposed default you can accept, correct or replace, plus a coverage board showing which topics are covered. The number of rounds scales with the idea: `throwaway`, `personal` or `shared`.
5. **Challenge.** Before writing: conflicts between your wishes, whether the platform allows them, what a builder would have guessed, the riskiest assumption with its cheapest test, and a keep/drop criterion.
6. **Brief.** Written to `briefs/YYYY-MM-DD-<slug>.md` (in the outer notes directory if there is one, else the project root; an earlier brief on the same idea is updated, not overwritten), checked by a script, then read by a fresh subagent that sees only the brief and lists what it still couldn't build from. Findings are folded back before you see it.
7. **Confirm and stop.**

Facts you didn't state are tagged `(inferred)` or `(assumed)`, and things you accepted from a proposal are listed separately from things you said.

## Install

```bash
./install.sh                    # dry run, prints the targets
./install.sh --project DIR      # DIR/.claude/skills/dowse
./install.sh --global           # ~/.claude/skills/dowse
./install.sh --uninstall-global
```

Then in Claude Code, start a new session and run:

```
/dowse <your idea, or a path to notes>
```

The skill is manual only (`disable-model-invocation`), so it never starts on its own.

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

First version. It has been through simulated interviews at all three scales and one live run.

## License

Apache License 2.0. See [LICENSE](LICENSE).
