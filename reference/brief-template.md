# Brief template

Copy to `briefs/YYYY-MM-DD-<slug>.md`. Delete sections that do not apply. Every section is an answer, not a heading to fill: if the interview did not settle it, write "Undecided" and move it to Open decisions.

Provenance: unmarked facts were stated or confirmed by the user. Tag the rest `(inferred)` or `(assumed)`.

```markdown
# <Tool name or working title>

<!-- dowse brief 1 -->

Status: draft | confirmed (YYYY-MM-DD)
Scale: throwaway | personal | shared
Recommendation: <optional, e.g. "use X instead of building">

## One line
<What it is and for whom, one sentence in the user's words.>

## Job and trigger
<The concrete moment of use, what happens today, what should be different.>

## Users and situation
<Who, in what state, how often, on what device. For a personal tool: you, and when.>

## Success and kill criteria
- Keep if: <observable signal>
- Drop if: <observable signal>

## Smallest slice
<The thinnest version that is already useful. Sized to one sitting where possible.>

## Non-goals
- <Explicitly not doing, chosen by the user.>

## Data and storage
<Inputs, sources, realistic min / typical / max volumes, formats, privacy, where it lives, who owns it.>

## Behavior and states
<Main flow plus the states that matter: empty, first-run, error, partial, offline, large, expert.>

## Evidence on hand
<Real samples a builder needs: paths to example data or files, a pasted sample, screenshots, access details. State absences: "no sample available". Never fabricate samples.>

## Landscape
<What exists, what is reused, what this replaces, why not use X.>

## Constraints
<Binding platform, stack, hosting, dependencies, budget. Mark everything else free.>

## Lifecycle
<Who maintains it, how it fails, backup, what happens in six months, how it is retired.>

## Riskiest assumption
- Assumption: <...>
- Cheapest test: <...>

## Acceptance criteria
- [ ] <action and observable result>
- [ ] <action and observable result>
- [ ] <action and observable result>

## Decisions and conflicts
- <Risk or conflict raised in the interview> -> <how it was settled, or "see Open decisions">

## Open decisions (builder must not choose)
- <Decision>. Default: <proposal>. Resolve by: <ask the user | build slice and see | ...>

## Vocabulary
- <User's term>: <meaning>

## Provenance
Stated by the user (own words): <...>
Accepted from a proposal (recommended option, "yes", "sure"): <...>
<Which facts came from notes or the repo rather than the user. Which parts were assumed.>
```

Rules:
- Acceptance criteria name an action and an observable result, at least three, each verifiable by the user.
- Every open decision has a default and a way to resolve it. Order them by the cost of guessing wrong and mark the first three `(decide first)`; a builder should not start before those are settled.
- Non-goals are choices the user made, not exclusions you invented.
- Keep it as short as the idea allows. A throwaway brief may be a screen long.
