# Recipes to try

<!-- dowse brief 1 -->

Status: draft
Scale: personal

## One line
A phone tool for keeping track of recipes I want to try, that brings them back in front of me when I plan the week's cooking.

## Job and trigger
On Sunday I think about what to cook for the week, standing in the kitchen with my phone. Today I save recipes as screenshots or open browser tabs and then forget them; at planning time I never think of the saved ones and pick what I already know. A notes app was tried and became a graveyard. What should be different: the saved recipes appear at the Sunday moment, so I actually cook some of them. What exactly will make that work is not known (see Open decisions).

## Users and situation
Me, the only editor, on my phone, mainly Sunday planning in the kitchen, plus saving a recipe whenever I come across one. My partner may view the week's list (view only).

## Success and kill criteria
- Keep if: I cook at least two of the saved recipes in a month.
- Drop if: that has not happened after two months.

## Smallest slice
- Save a recipe on my phone in a few seconds.
- Sunday list: a plain list that mixes newly saved recipes with ones I have not cooked in a long time, to pick this week's meals from.
- Mark a recipe as cooked with one tap (inferred), needed to know what was cooked long ago.

## Non-goals
- No meal planning calendar.
- No shopping list.
- No nutrition information.

## Data and storage
Inputs: recipes I come across, currently as screenshots and open tabs (links). Volume: not stated (see Open decisions). Recipes must stay readable as plain text, or the original screenshots stay as the fallback. Where the data lives: undecided. Owner: me.

## Behavior and states
- Main flow: save, see the Sunday list, pick, tap cooked.
- Partner: sees the week's list through a link or by looking at my phone, no account, view only.
- Empty and first-run states: not discussed (see Open decisions).

## Evidence on hand
No sample available. The three recipe screenshots and the tab list I mentioned are not in the project folder. A builder must not guess formats; ask me for them or build the slice without them and see.

## Landscape
Notes app: tried, became a graveyard that I never reopen. Bookmarks, screenshots and tabs: the current habit, same outcome. Why this would be different: unknown, to be found out by building the slice.

## Constraints
- Must work on my phone.
- The partner's link must open without an account.
- No paid hosting.
- Stack: no preference, free for the builder to choose.

## Lifecycle
I maintain it. If it breaks I lose only the convenience: recipes stay readable as plain text or as the original screenshots. If forgotten for six months, I fall back to screenshots and tabs.

## Riskiest assumption
- Assumption: showing saved recipes, including long-uncooked ones, at the Sunday planning moment changes what I cook.
- Cheapest test: build only save plus the Sunday list, use it for two months, and count the saved recipes I cooked.

## Acceptance criteria
- [ ] On my phone I save a recipe in a few seconds and it appears in the Sunday list.
- [ ] After I mark a recipe as cooked with one tap, it drops out of the long-uncooked group.
- [ ] The Sunday list shows both newly saved recipes and ones not cooked for a long time.
- [ ] My partner opens a link on their phone without logging in and sees the list but cannot edit it.

## Decisions and conflicts
- "No paid hosting" versus "partner opens a link" versus "data in a plain-text file I own" -> not yet resolved; see Open decisions (where the data lives).
- "Only me" versus "partner might view" -> partner is view-only.

## Open decisions (builder must not choose)
- What counts as "a long time" without cooking. Default: 60 days (assumed). Resolve by: ask me.
- How many recipes the Sunday list shows. Default: 10 (assumed). Resolve by: build the slice and see.
- Where the data lives given no paid hosting. Default: a plain-text file that I own. Resolve by: ask me.
- Format of a saved recipe (link, screenshot, pasted text). Default: link or screenshot with a title. Resolve by: ask me for the sample screenshots and tab list.
- What makes this different from the notes app. Default: unknown. Resolve by: build the slice and see.

## Vocabulary
- Sunday list: the plain list of recipes I pick this week's meals from.
- Graveyard: a place where saved recipes go and are never reopened.

## Provenance
Stated by me in the interview: everything unmarked. Inferred: the one-tap cooked marking. Assumed: the defaults listed under Open decisions (60 days, 10 recipes, plain-text file).
