# Design notes

Why dowse works the way it does.

- **Interview, not form.** It opens with one open question about the moment of use, with no suggested answer, so a default can't anchor the reply.
- **Ends on coverage.** The interview stops when the important topics are covered, with a round cap by scale, not after a fixed number of questions.
- **The user's words win.** Terms, constraints and taste are recorded as given. Facts the user didn't state are tagged `(inferred)` or `(assumed)`.
- **Challenge step.** Before the brief it checks constraint conflicts, feasibility and the riskiest assumption, because a plan can sound good and not be buildable.
- **Smallest slice.** Every brief names one.
- **Builder test is mandatory.** An isolated subagent that sees only the brief must be able to start work. This found more gaps than the interview itself.
- **Persisted brief.** `briefs/YYYY-MM-DD-<slug>.md`, so later sessions can read it and two ideas in one project don't collide.
- **Read-only evidence.** Sample files are read, never modified, and only their path is recorded.
- **One decision point.** The challenge message carries the open decisions and the choice "brief only" or "brief and implement". No code, scaffolds or tickets unless the user chose implement (default: brief only). No second confirmation after the brief.
- **Model-invocable.** Claude may start it when you ask. If it starts interviews unprompted, add `disable-model-invocation: true` to the frontmatter.
