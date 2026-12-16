---
name: dowse
description: "Use when the user has a rough idea for a tool, feature, or project and wants to turn it into a plan by being interviewed: requirements gathering before any code. Interviews in short rounds, tracks which topics are covered, challenges hidden assumptions, and writes a confirmed, dated brief in `briefs/`. Writes no code unless the user chooses "brief and implement" in the one decision message. Not for ideas that are already specified, or for pure implementation."
argument-hint: "[idea or path to notes] [--scale throwaway|personal|shared]"
user-invocable: true
---

A land surveyor walks the ground and maps boundaries before anyone builds. Do the same for an idea: interview the user until the important topics are covered, then write a brief a builder could work from without coming back with questions. You build nothing, unless the user explicitly chose "brief and implement" in the challenge message (step 3).

Core principles:
- **The user's words win.** Record their terms, their constraints, their taste. Redirecting a clear intent toward what you would build is failure.
- **Never invent.** No users, metrics, deadlines, features, or constraints the user did not state or confirm. "Unknown" and "undecided" are valid, valuable entries.
- **Ask only what changes the build.** If the repo, notes, or earlier answers settle it, assert it and invite correction instead of asking.
- **The AI's default is the enemy.** Left alone you will inflate scope, smooth over gaps, and fill every section with plausible text. `reference/defaults-to-refuse.md` lists these; read it before the first question.
- **One decision point.** The challenge message (step 3) is the only place the user decides: open decisions and what happens next (brief only, or brief and implement). Their answer is final; write the brief without asking again. Stop at the brief unless they chose implement.

## Flow

### Question style at a glance

| Moment | Open or default? | Counts toward the cap? |
|---|---|---|
| Step 1 question (moment of use) | Open, no default | No |
| Job, trigger, and (shared scale) users in later rounds | Open | Yes |
| All other round questions | Proposed default | Yes |
| Closing round (landscape, lifecycle, constraints; max 2 questions) | Proposed default | No |
| Evidence request (path to a sample) | A request, not a question | No |
| Challenge message's last lines (open decisions, then brief only or brief and implement) | Proposed default | No |

Every question line carries `❓`. The cap is a soft limit: the closing round and the challenge are the only things allowed beyond it.

### 0. Orient (silent, before any question)

Scope: read only the current directory and paths the user names; never search elsewhere on the machine (a search can find the very thing a replay test must not see, and reads files nobody pointed you at). If the idea concerns existing software that is not in the current directory, ask for its path in the step 1 message as a request (not a counted question). Read what exists: the project's `CLAUDE.md`, README, tickets, notes, ideas files, `logs/`, a sibling or outer note file for the project, existing briefs (see below), the source files the idea touches (read-only), and anything the user pointed at. When docs and code or logs disagree, trust code and recent logs and flag the stale doc. Form hypotheses and mark which topics from `reference/topics.md` are already answered by evidence. Treat repo evidence as a hypothesis, not approval.

Look in `briefs/` (in the outer directory and the project root) and for a legacy loose `BRIEF.md` at those places. If one covers the same idea, do not overwrite it silently: ask what is stale or missing and update it in place. A new or different idea gets a new dated file; never reuse another idea's brief.

### 1. Read the idea back, then ask one open question

Restate the idea in one sentence ("I read this as: ..."), say which scale you assume, then, if Step 0 found how things work today, say it in one or two sentences with its source ("From the repo: <fact> (<file>). Correct me if out of date."); state present facts only, never a direction. Then ask **one open question with no proposed answer**, aimed at the moment of use: what happens today when this need comes up, and what should be different? A default offered here anchors the answer, so offer none. Mark that question line with `❓` like every other question.

Size the interview in the same message and say how many rounds you expect. If the idea is one small change to something that already exists (a single feature, a flag, a prefix), plan the frame round plus one more, then the challenge, and say so ("this looks small, so two rounds; tell me if it is bigger"). The user can always extend or cut it short.

Scale sets depth (confirm it in the same message, user may correct):
- `throwaway`: used once or briefly. One round of 2 questions after the open question (the frame round, folded together with the landscape question), and it must include the landscape question (does an existing command or tool already do this?): for one-off scripts the best result is often "use X, do not build". The challenge step follows the user's answers as a separate message; for throwaway scale the challenge may be short (conflicts, riskiest assumption, cheapest test, drop-it signal).
- `personal`: the user builds, uses, and maintains it. Two to three rounds. Default.
- `shared`: other people depend on it. Three to four rounds, and stakeholders become a topic.

### 2. Rounds

**Round 1 is the frame round**, because ideas often arrive as one or two vague sentences. Before any in-depth questions, get the rough shape, the goal, and the no-gos (what it must not be or do), quickly: ask 2-3 short questions covering (a) what the finished thing roughly is and what it is for, (b) what success looks like at a glance, (c) the no-gos. Ask the no-gos open ("what must this not do or become?"), never as a proposed default: a no-go you propose and the user accepts becomes a constraint the user never chose (in a test, "no new permissions" was accepted this way and then conflicted with the feature). Later rounds go deep on the remaining topics. If the idea was already precise, or the step 1 answer settled these, skip the settled parts of the frame round and say so in one line.


From round 2 on, each round: 2-3 questions, preferably on different topics (two questions on one topic are fine when a conflict or default correction needs it). Pick the uncovered topics where an answer would most change what gets built. For each, ask a question that carries a proposed default so the user can reply "yes". Frame landscape questions neutrally ("What do you use today for this, and what is wrong with it?"), not with your own guess about why existing tools fail. Do not ask the job and trigger again in round 1 once the step 1 answer gave a concrete moment; follow up narrowly on what it left open. When an answer reframes the problem (the real gap differs from the stated idea), say so in one line and steer the remaining questions at the real gap. Exceptions, asked open with no default: the job and trigger, and who the users are, because those are the ones a default would anchor. For `personal` scale the user is already known (them): assert it and add only what is missing (other editors such as agents, devices, frequency) instead of asking who the users are.

- Use the structured question tool when it exists in your tool list; if it does not, ask in chat and stop until the user replies. Probe once with a real round before concluding no one can answer. Never answer your own questions.
- Tool mechanics (Claude Code's question tool needs 2-4 options per question and shows the user a dialog): ask the step 1 open question and any other open question as plain chat text, never through the tool, because inventing options anchors the answer. Ask defaulted questions through the tool: the proposed default first, marked "(Recommended)", plus real alternatives; the user's free-text "Other" is always available. Put what the question is for into the question text itself, because the user may see only the dialog. In the tool, the `❓` marker is unnecessary; in chat text keep it.
- Mark each question line with `❓`. Questions only on lines of their own, one per line.
- No canned menus when the question is open. Options only when the choices are real.
- Show the **coverage board** with every round's questions (the first one follows the user's answer to the step 1 question), so the user sees what the questions are for. Board: (3-10 plain lines): `topic: covered | inferred | open | parked`. Mark only exceptions loudly; routine rows stay plain. Say in one line what changed since the last board (for the first board: what the open answer settled).
- Rows settled by evidence start as `inferred`; confirm an inferred row with the user only when being wrong would change the build, and then inside a round's defaulted questions, not as an extra round. A topic is `covered` once the answer is concrete (a corrected default counts the same as a confirmed one); `inferred` while only evidence or your reading backs it. `parked` is for a decision the user could not make yet and that became an open decision; the board row names how it will be resolved. A conflict between two answers is named in prose and asked about in the next defaulted question.
- Do not echo answers back flatteringly. Reflect only what changes the picture, and name conflicts between answers when you see them.
- When an answer is "I don't know yet": do not push. Record it as an open decision with a proposed way to find out (often: build the smallest slice and see). That is a result, not a gap.

Ask the landscape question no later than round 2 at every scale (a shared spreadsheet, a chat poll or an existing service may make the build pointless); do not hold it for the closing round. The open question in step 1 does not count as a round. If the cap is reached while landscape (why not an existing tool), lifecycle (what happens in six months) or constraints is still unasked, add one closing round (max 2 questions) for just those, which does not count toward the cap; these are the topics most often skipped and most often fatal for personal tools.

Stop asking when every topic is covered, confirmed-inferred, or parked with a reason, or after the round cap for the scale, or when the user says stop. Do not interview forever.

### 3. Challenge before writing

Before the brief, send one message with these parts. This is where "sounds good on paper" gets caught:

1. **Constraint conflicts.** Check every pair of constraints and wishes for incompatibility (for example "no paid hosting" + "partner opens a link" + "data is a local file" + "saved from a phone" cannot all hold without a decision). Name each conflict and offer two or three ways to resolve it as options for the user to choose. Do this before the brief: a brief with an unresolved conflict is not buildable. Also check feasibility: anything the wished-for behavior needs from the platform that it may forbid or gate (a reserved shortcut, a permission that shows a warning, a feature off by default in some modes). If unsure, make a feasibility spike the cheapest test of the riskiest assumption.
2. **Implied requirements.** Anything an answer implies without the user saying it ("haven't cooked in a long time" implies recording when something was cooked). List these as `(inferred)` for confirmation.
3. **What I would have built.** Three guesses (the three that would change the build most, when there are more) a builder would make from the answers so far that the user has not confirmed (a default, a feature, a stack choice). Each is an invitation to correct.
4. **Riskiest assumption.** The one assumption that, if wrong, makes the tool not worth having, plus the cheapest test of it (usually a slice buildable in an hour or a day).
5. **Kill criterion.** What the user would observe after using it for a while that means: stop, drop it. Propose one; they edit it. If the user already named one, confirm their wording instead of proposing another.

This message is the single decision point. End it with the decisions as the last lines (nothing after them), each on its own `❓` line with a proposed default so "yes" works: first each open decision, then one final line: "Next: (a) write the brief only, or (b) write the brief and then implement the smallest slice? Default: (a)." "Fine" or "yes" takes every default, including (a). Choosing (b) means the user hands over the go-ahead for the build; it covers only the smallest slice in the brief.

### 4. Write the brief

Write the brief from `reference/brief-template.md` to `briefs/YYYY-MM-DD-<slug>.md`, never a loose `BRIEF.md`. The date is the current time minus 6 hours (the day starts at 06:00); the slug is a short kebab-case form of the idea. Location: the `briefs/` directory (create it if missing) in the project's outer (notes) directory when one exists, resolved in this order: the superproject root if the project is a git submodule; the nearest ancestor git repo that contains the project; the parent of the project repo if it holds `CLAUDE.md` or `logs/`. Otherwise the project root. Say the path you chose. Omit sections that do not apply instead of padding them. Keep provenance honest: a fact is "stated by the user" only if the user said it in their own words. Choosing a recommended option, answering "yes" or "sure" to a proposal or to the challenge message is `(accepted)`, listed separately in the Provenance section. Tag facts the user did not state: `(inferred)` for evidence-based, `(assumed)` for your guess (write the tag exactly so, a reason may follow after a colon: `(assumed: no source)`). Numbers and defaults you propose in Open decisions are `(assumed)` too. This includes stack and platform: a stack mentioned in passing is `(inferred)`, never binding. Then:

1. Run `<skill-dir>/scripts/check-brief.sh <path>` (`<skill-dir>` is the folder holding this SKILL.md; inline code spans are ignored by the checker, so quote real angle-bracket values in backticks). Fix every failure; justify or fix each warning.
2. The builder test is required before presenting the brief. If a subagent tool is available, run it from `reference/review.md` in an isolated subagent that sees only the brief. Fold its blocking questions back in (and re-run the checker; re-run the builder test once if the fixes were material): ask the user the ones only they can answer, fix the ones the brief should have settled. If no subagent tool exists, run the same test yourself and open the report with `⚠️ DEGRADED: single-context` (a degraded run is a failed run unless it says so on its first line).
3. Walk the challenge message and the interview once more: every risk, conflict, or choice raised must appear in the brief as a decision or an open decision. Keep and drop criteria must partition the outcomes (no gap between them), and acceptance criteria must not hard-code counts the user gave only approximately.
4. Verify the file exists at the stated path before claiming it does.

### 5. Report, then stop or implement

The user's answer to the challenge message was the confirmation: apply it (corrections, decisions, the defaults they took) to the brief, set its status to `confirmed (YYYY-MM-DD)`, list taken defaults as `(accepted)`, and re-run the checker. Do not ask whether the brief looks correct, and do not show a second summary for approval.

Ask again only in an exception: the answer introduced a new conflict between statements, a new open decision the brief cannot settle, or the builder test found a question only the user can answer. Name it in one `❓` line as the last line and stop after their answer.

Then:
- **(a) Brief only:** report the path in one or two lines and name what could follow (a ticket per acceptance criterion, a build). Stop. Write no code, scaffolds or tickets.
- **(b) Brief and implement:** if no exception applies, build the smallest slice from the brief now, in the project, without asking. Stay inside the brief: no extra features. Decisions you make that the brief did not settle go in one short chat list at the end, each line plain, with `⚠️` only for something the user should review. If a problem comes up that the brief did not consider and you cannot resolve within it, stop, and report concisely: what happened, what you did so far, the options, with the question on a last `❓` line.

## Rules of thumb

- Propose a stack or tool only when the user signals a preference or the choice is binding. Then propose a plain default once and record the answer or "delegated: <choice and why>".
- Write the brief in the user's vocabulary. Add a Vocabulary section for terms you were given.
- Sample files the user points to: read them read-only, never modify, and record only the path in the brief. When testing the skill against an already-built tool, never read the finished tool or its docs: they are the answers.
- Ask for evidence, not descriptions (a request in the message where the data topic is covered, not one of the counted questions): a path to a real sample file, a screenshot, an example of the data. The brief's Evidence on hand section lists them; a builder who cannot open a sample will guess formats.
- If the idea turns out to be several tools, say so and offer to split into briefs; do not blend them.
- If an existing tool may do the job, record it as the first Open decision ("try X first; build only if it cannot do A, B, C"), with the checks that decide it, or add a `Recommendation:` line under the status lines of the brief.
- If the interview reveals the idea is not worth building, say so plainly. A brief that concludes "don't build this, do X instead" is a good result.
