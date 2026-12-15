# Builder test

An independent read of the brief by someone who has not seen the interview. This catches what the interviewer's context hides: gaps filled by memory of the conversation.

## Run

When a subagent tool exists, run it in an isolated subagent. Give it **only the brief's path and this prompt**, not the conversation, not your summary of the brief. Running inline when a subagent tool exists is a degraded run: open the report with `⚠️ DEGRADED: single-context (<reason>)`.

The checker lives at `<skill-dir>/scripts/check-brief.sh`; pass the builder its path only if it needs to run it.

Prompt:

> You are the person who must build what this brief describes, starting tomorrow, without being able to reach its author. Read only `<path>`. Do not write code.
>
> 1. List every question you would have to ask before the first hour of work, ranked by how much work would be wasted if you guessed wrong. Cap at 10.
> 2. List every statement that sounds specific but has no way to check (adjectives, "etc.", "as needed").
> 3. List anything that reads as invented rather than stated: a persona, number, or feature with no provenance.
> 4. Name what you would build first and what it would do. One short paragraph.
> 5. List any two statements in the brief that cannot both be true or cannot be built together.
> 6. Say which acceptance criterion you could not verify and why.

## Fold the result back

- Question the user alone can answer: ask it in the confirmation message (as a `❓` line).
- Question the brief should have settled: fix the brief, from the interview, not from guessing.
- Invented or unverifiable item: remove, mark `(assumed)`, or turn into an open decision.
- If "what I would build first" differs from the slice the user described, the brief is not done.

Check specifically: do the keep and drop criteria leave a gap, and does the brief resolve every risk the interview raised? (The builder test on the photo brief found both.)
