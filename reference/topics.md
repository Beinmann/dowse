# Topic map

The coverage map the interview works through. Each topic has: why it matters, what to find out, and a "good enough" test. Depth scales: `throwaway` needs only the first six plus landscape (7); `personal` all but 12; `shared` all.

Order is not the interview order. Pick by impact on what gets built.

| # | Topic | What to find out | Good enough when | If skipped, the AI builds... |
|---|---|---|---|---|
| 1 | **Trigger and job** | When and where the need arises, what the user does today, what is painful or missing | You can describe one concrete moment of use | A solution to a generic problem |
| 2 | **Users and situation** | Who uses it, in what state (rushed, tired, on a phone), how often. For a personal tool: the user's own habits and devices | A realistic usage scene, not a persona | An invented persona and a polite UI |
| 3 | **Success and kill criteria** | What makes it worth keeping, what observation means drop it | One observable keep signal and one drop signal | Something that can never fail, so never gets judged |
| 4 | **Smallest slice and non-goals** | The thinnest useful version; what is explicitly not being done | Slice fits one sitting; at least one non-goal the user actually chose | Everything plausible: auth, settings, export, dark mode |
| 5 | **Data and storage** | What goes in, where it comes from, sizes, formats, privacy, where it lives, who owns it | Realistic min / typical / max volumes, a home for the data, and one real sample (or its path) a builder can open, or a stated absence ("no sample yet: today it is screenshots") | A database the user did not want, with invented fields and guessed formats |
| 6 | **Behavior and states** | Main flow plus empty, first-run, error, partial, offline, huge, expert use | The two or three states that matter are named | Happy path only |
| 7 | **Landscape** | What exists already (own tools, off-the-shelf), what to reuse, what this replaces, what it must work with | The user has said why not use X | A rebuild of something that already exists |
| 8 | **Constraints** | Platform, stack preferences, hosting, dependencies, time and skill budget, rules in the user's setup | Binding ones listed; the rest marked free | Fashionable defaults that fight the user's environment |
| 9 | **Lifecycle** | Who maintains it, how it breaks, backup, upgrades, how it is retired or migrated | One sentence on "what happens in six months" | A tool that rots silently |
| 10 | **Riskiest assumption** | The thing that, if false, sinks it; cheapest test | Named, with a test that costs less than the build | Confidence without evidence |
| 11 | **Do-not-invent list** | Decisions a builder must bring back instead of choosing | Each has a default and a way to resolve | Silent choices on the user's behalf |
| 12 | **Stakeholders** (shared only) | Who else is affected, who approves, who is blocked if it fails | Named roles and what each needs | A tool only its author understands |

## Probing

Questions are prompts for thinking, not scripts. Prefer concrete over abstract:

- Trigger: "Last time you needed this, what did you do, step by step?"
- Input path: "Where does the thing you want to capture come from, and how does it get into the tool (share sheet, paste, typing, a file)?"
- Slice: "If you could only have one thing working by tonight, which?"
- Non-goals: "What would you be annoyed to find I had added?"
- Wrongness: "What would make the result feel wrong even if it worked?"
- States: "What does it show the first time, and when there is nothing?"
- Outside changes: "While this is open, something else edits the data (you, an agent, a sync). What should you see, and what should happen to a half-finished edit of yours?"
- Lifecycle: "If you forgot about this for six months, what breaks first?"
- Landscape: "Why not just use <the obvious existing option>?" (ask only when it applies)
- Riskiest assumption: "What are we assuming that, if false, makes this pointless?"

## Questions to avoid

- Anything the repo, notes, or an earlier answer settles. Assert it instead: "I read the data as plain Markdown files in this repo; correct me."
- Aesthetic or technical menus nobody asked for ("modern or minimal?", "React or Vue?").
- Multi-part questions. One decision per question.
- Questions whose answer would not change the brief.
