# Friday lunch order page

<!-- dowse brief 1 -->

Status: draft
Scale: shared

## One line
A shared page where my team of 12 each enter their own Friday lunch order, so I no longer chase everyone in chat; I run it, they use it.

## Job and trigger
Trigger: Friday morning, before the restaurant order goes out. Today: I post in the team chat at 10, people reply in different formats, three forgot last Friday, two changed their order after I had placed it, and I type everything into the restaurant's site at 11:30. Wanted: everybody enters their own order on one page, the page locks at 11:15, and I get a list I can copy to the restaurant.

## Users and situation
- 12 people on the team; 9 in one office, 3 remote; mostly on laptops; all in the same chat tool.
- They open a link without logging in; names are picked from a list of the 12. No accounts.
- Strangers must not see orders.
- Admin: me. Someone else must be able to enter the menu when I am away; who is not known.
- Frequency: weekly, Fridays. (inferred: from "Friday lunch order")

## Success and kill criteria
- Keep if: on at least 3 of the first 4 Fridays, I chase at most 1 person and enter at most 1 order myself. (assumed: proposed threshold, to be confirmed)
- Drop if: on 2 or more of the first 4 Fridays, I chase more than 1 person or enter more than 1 order myself. (assumed: proposed threshold, to be confirmed)

## Smallest slice
One page for one Friday: pick your name from the list of 12, pick one menu item, add a note, save; edit until 11:15; after 11:15 the page is locked and only I can change orders; a copyable list of all orders for me. The menu can be entered by editing it directly (assumed: no menu editor needed for the first slice).

## Non-goals
- No accounts or logins.
- Not ordering on the restaurant's behalf: I still copy the list to the restaurant myself (restaurant has no group-order feature).

## Data and storage
- Menu: about 30 items, entered by me once per season; format and where it is edited (a file or a page) are undecided, see Open decisions.
- Orders: 12 people, one order each per Friday, with a free-text note (such as a dietary request).
- Orders are private to the team; strangers must not see them.
- Where it lives: a small thing on a machine at the office or on a cheap host; free or near free. Not decided, see Open decisions.
- Prices, quantities and order history across weeks: not stated. (assumed: not needed)

## Behavior and states
- Main flow: pick name, pick menu item, add note, save; changes allowed until 11:15.
- After 11:15: locked for everyone except me.
- Person has not ordered by the deadline: stated problem (three forgot), whether the page shows who is missing is undecided.
- Empty state: no orders yet, the list for me is empty. (inferred)
- Menu not yet entered for the season: page cannot take orders. (inferred)
- Each Friday starts with no orders carried over from the previous Friday; orders are keyed by Friday's date. (assumed: reset by date, not by manual clearing)
- The 11:15 lock is checked on the server clock in the team's local time zone, not in the browser. (assumed: time zone not stated)

## Evidence on hand
No sample available: no menu file and no copy of last Friday's chat replies were provided. The restaurant's menu (about 30 items) is the data a builder needs; I will provide it when the menu is entered.

## Landscape
- Tried a shared spreadsheet once: people overwrote each other's rows.
- The restaurant has no group-order feature.
- Chat-tool polls or a free form tool: not discussed, see Open decisions.

## Constraints
- Free or near free.
- Host: a small machine at the office, or a cheap host. The 3 remote people must reach the page, so it must be reachable from outside the office.
- No accounts; names picked from the list of 12.
- Link opens without login, yet strangers must not see orders.
- Stack: free.

## Lifecycle
I maintain it. When I am away someone else must be able to enter the menu; who is not known. Backup of the menu and orders, and what happens when the host disappears: undecided. The menu changes about once per season.

## Riskiest assumption
- Assumption: all 12 will use the page by 11:15 instead of replying in chat, including the three who forgot last Friday. (inferred)
- Cheapest test: build only the smallest slice for one Friday with the menu typed in by hand, post the link in chat at 10 and count how many of the 12 ordered themselves by 11:15 without being chased.

## Acceptance criteria
- [ ] Opening the link without any login lets a teammate pick their name from the list of 12, pick a menu item, add a note and save; the order then shows on their next visit.
- [ ] A teammate can change their saved order before 11:15; after 11:15 the same attempt is refused with a visible message.
- [ ] After 11:15 I can still change or add any person's order.
- [ ] I can open one view listing every person's order with its note, and copy it as plain text, one line per person (name, item, note), to paste into the restaurant's site.
- [ ] Opening the page's base address, or an address with a wrong link token, shows no orders and no names.
- [ ] The next Friday starts with no orders from the previous Friday visible as current orders.

## Decisions and conflicts
- Link opens with no login, yet strangers must not see orders -> see Open decisions (access to the page).
- Names are picked from a list and there are no accounts, so anyone can edit anyone's order (the spreadsheet overwrite problem in another form) -> see Open decisions (impersonation).
- Remote people need outside access while a machine at the office may sit behind the office network -> see Open decisions (hosting).
- Only I can change orders after 11:15, but no accounts exist -> see Open decisions (admin identity).
- Someone else must be able to enter the menu when I am away, who unknown -> see Open decisions (backup admin).
- Late changes: decided, lock at 11:15, only I can change after.
- An order is a menu pick plus a note: decided.

## Open decisions (builder must not choose)
- Menu entry. Default: (assumed) a plain text file with one item per line, edited by the admin. Resolve by: ask the user, and by the backup editor's skill.
- Time zone and Friday rollover. Default: (assumed) server in the team's time zone; a new Friday starts after the previous Friday's lock. Resolve by: ask the user for the time zone.
- Try a chat poll or a free form tool first; build only if it cannot do one order per named person, a lock at 11:15, and a copyable list. Default: (assumed: ask me whether my chat tool has polls or forms) Resolve by: ask the user.
- Access to the page. Default: (assumed) an unguessable link shared only in the team chat, anyone with the link sees orders; the acceptance criterion tests only that guessing or omitting the token shows nothing. Resolve by: ask the user; stronger option is a shared passcode.
- Impersonation of another teammate. Default: (assumed) trust within the team, no PIN, with a visible note of who last changed each order. Resolve by: ask the user after the first Friday.
- Hosting. Default: (assumed) a cheap or free host reachable from outside the office. Resolve by: ask the user for hosting budget and whether the office machine is reachable from outside.
- Admin identity after 11:15. Default: (assumed) a second secret link known to me only. Resolve by: ask the user.
- Backup menu editor when I am away. Default: (assumed) the same admin link may be handed to one named person. Resolve by: ask the user to name that person.
- Whether the page shows who has not ordered yet. Default: (assumed) yes, a visible list of names without an order. Resolve by: ask the user.
- Keep and drop thresholds. Default: the thresholds under Success and kill criteria (assumed). Resolve by: ask the user to edit.
- Backup of menu and orders. Default: (assumed) a plain copy of the data kept off the host. Resolve by: ask the user.

## Vocabulary
- Friday lunch order: the weekly group order sent to the restaurant.
- Menu: the restaurant's list of about 30 items, entered once per season.
- Lock: the page refuses changes from teammates after 11:15.

## Provenance
All facts about the team, the restaurant, the deadline, the spreadsheet attempt and the constraints were stated by the user. Marked inferred: weekly frequency, empty and new-week states, the riskiest assumption. Marked assumed: keep and drop thresholds, defaults in Open decisions, and the slice details beyond the user's described flow.
