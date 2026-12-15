# Ticket board

<!-- dowse brief 1 -->

Status: draft
Scale: personal

## One line
A browser board over my plain Markdown ticket files, so I see all tickets by status and change them without hunting for the file.

## Job and trigger
I want to see where all my tickets stand and push a few forward. Today that means listing files in the terminal, opening each one and editing the status line in the frontmatter by hand. That is annoying and I cannot see the whole picture. It should be a board showing everything by status, where I can edit a ticket without finding its file.

## Users and situation
Me, on my own projects. Agents and I also edit the same files directly, so the tool is not the only writer. I sometimes run it inside a container behind a proxy. Frequency: (assumed) a few times a week.

## Success and kill criteria
- Keep if: I use it instead of the terminal within a week.
- Drop if: after one month I still change a ticket's status by editing the file myself more often than by using the board. Only my own edits count, not agents'.

## Smallest slice
A board with one column per status and a detail view to read and edit a ticket. Test-first slice before the detail view: board plus moving status only, on one real tickets folder, reached through the container address.

## Non-goals
- No accounts.
- No multi-user.
- No timeline or calendar views in the first version.

## Data and storage
- Input: plain Markdown ticket files with frontmatter, one `tickets/` folder per project. I have several projects, each with about 50-150 tickets (min unknown, max about 150). I point the tool at any one folder.
- The files stay plain Markdown and are the only source of truth. The tool keeps no copy of its own. (inferred from "must stay plain Markdown" and hand and agent edits)
- Optional small config file in the tickets folder lists statuses and their order. Default: open, in-progress, blocked, deferred, done.
- A status not in the config gets its own column; it is never rejected.
- Writes change only the field I changed. (inferred)
- Privacy: no network exposure beyond my proxy; no login.

## Behavior and states
- Board: one column per status, cards show the title, sorted by id.
- Move a ticket by drag and drop, and also by a keyboard way. (exact keys undecided)
- Detail view: edit the body and the frontmatter fields status, area and priority as fields, not as raw file text.
- File changed on disk since I opened it: the save is refused, my draft is kept, I see the disk version and choose. Never overwrite silently.
- Unknown status: own column.
- Ticket with no status: (assumed) shown in an "unsorted" column. Not confirmed.
- Empty folder, malformed frontmatter, first run: undecided.

## Landscape
I surveyed existing ticket tools (a ticket for that survey exists). None keep plain Markdown files as the single source of truth with a UI on top, so I am building my own.

## Constraints
- Browser UI, started from the terminal, local only, no login.
- Runs sometimes in a container behind a proxy that gives each container port its own subdomain like `PORT.CONTAINER.localhost` (PORT and CONTAINER stand for the real values), no path prefix. The tool must accept those host names and let me add more.
- Start with one command, stop with one command, may run in the background; I do not want to babysit a terminal.
- Node (stated by me as the thing that may break). Other stack choices are free.

## Lifecycle
If I forget it for six months it is simply not running and the files are untouched. The one risk is that it breaks when Node updates, which I accept.

## Riskiest assumption
- Assumption: I will start the tool by habit, also in the container, instead of reaching for the terminal.
- Cheapest test: the board-plus-move-status slice on one real folder, reached through the container address, used for a few days before building the detail view.

## Acceptance criteria
- [ ] I run the start command with a folder path; the board appears at its `PORT.CONTAINER.localhost` (PORT and CONTAINER stand for the real values) address showing one column per status with all tickets of that folder.
- [ ] I drag a ticket to another column; only its `status:` value in that file changes, the rest of the file stays byte-identical.
- [ ] I move a ticket to another column using only the keyboard; the file changes as in the previous item.
- [ ] I add a second host name via the config; the board also loads under that name.
- [ ] A ticket with a status not in the config appears in its own column, and no ticket is dropped.
- [ ] I open a ticket, edit its body, status, area and priority fields, and save; the file shows those changes.
- [ ] I open a ticket, edit the file by hand elsewhere, then save: the save is refused, my draft is still there, I see the disk version and choose which to keep.
- [ ] I run the stop command; the board no longer responds and no ticket file has changed.

## Decisions and conflicts
- Concurrent edits (me, agents, UI) -> save is refused when the file changed, my draft is kept, I choose between versions.
- "Local only" versus running behind a container proxy -> no internet exposure, but host names like `PORT.CONTAINER.localhost` must be accepted; see Open decisions for where extra hosts are set.

## Open decisions (builder must not choose)
- Tickets with no status. Default: "unsorted" column. Resolve by: ask the user.
- Keyboard keys for moving a ticket. Default: arrow keys on a focused card. Resolve by: ask the user.
- Handling empty folder and malformed frontmatter. Default: show an empty board or a visible error on that card and never write to it. Resolve by: ask the user.
- Config file name and format. Default: none chosen. Resolve by: ask the user.
- How "stop" finds the running instance. Default: none chosen. Resolve by: ask the user.
- Which frontmatter field holds the ticket id and title. Default: none chosen. Resolve by: build slice and look at a real ticket.

## Vocabulary
- Ticket: one Markdown file with frontmatter in a `tickets/` folder.
- Board: columns by status, a card per ticket.
- Status, area, priority: frontmatter fields I edit as fields.

## Provenance
Stated by me: all of the above except the tagged items. Assumed: usage frequency, "unsorted" column. Inferred: no tool-owned copy, and writes changing only the edited field. Not asked: backups and how I get the container address in the first place.
