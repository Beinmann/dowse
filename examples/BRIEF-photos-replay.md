# Rename phone photos by date taken

<!-- dowse brief 1 -->

Status: draft
Scale: throwaway

## One line
A one-off way to rename about 400 phone-export photos and videos so they sort by date taken; run once, then thrown away.

## Job and trigger
The export has names like `IMG_4821.jpg`, plus some `.HEIC` and a few `.MOV`. They sort by number, not by when taken, because numbers restart after a phone reset. Wanted: names in the form `YYYY-MM-DD_HHMMSS` from the date taken.

## Success and kill criteria
- Keep if: all 400 files in the new folder sort by time taken, and a spot-check of five files shows the right date.
- Drop if: more than 20 files have no date.

## Smallest slice
Run over the whole export once and produce the new folder. A dry run that only prints old name, date found and new name for every file comes first (assumed: cheapest test of the riskiest assumption).

## Non-goals
- No in-place renaming; originals stay untouched, renamed copies go to a new folder.
- No guessing a date for files without one; they are left untouched and listed.

## Data and storage
About 400 files: `.jpg`, `.HEIC`, a few `.MOV`. Names `IMG_nnnn.ext`. Whether every file carries date info is unknown.

## Behavior and states
- Files with no date: left untouched and listed at the end.
- Videos: use the date tag converted to local time.
- Two files with the same second: must get distinct names (inferred: collision otherwise); suffix style undecided.
- Original extension is kept (inferred).

## Evidence on hand
No sample available now; the export folder path is not given.

## Landscape
The user has not checked for an existing tool and knows of `exiftool` only by name. See Open decisions.

## Riskiest assumption
- Assumption: every file has a usable date taken.
- Cheapest test: a dry run over all 400 files before renaming anything (assumed).

## Acceptance criteria
- [ ] Dry run lists old name, date found and new name for all 400 files, and renames nothing.
- [ ] The new folder holds a renamed copy of every file that has a date; the original folder is unchanged.
- [ ] Files without a date are listed at the end and left untouched.
- [ ] Sorting the new folder by name puts all 400 files in date-taken order; five spot-checked files show the correct date.
- [ ] Two files taken in the same second both survive with distinct names.

## Open decisions (builder must not choose)
- Use an existing tool (`exiftool`) instead of a custom script. Default: check first whether `exiftool` can do this in one command, and build nothing if it can (assumed). Resolve by: builder tests it on a few copied files and reports.
- Suffix for same-second names. Default: `_2`, `_3` appended (assumed). Resolve by: ask the user if any collision occurs in the dry run.
- Name of the new folder and where it lives. Default: a sibling folder next to the export (assumed). Resolve by: ask the user.

## Vocabulary
- Date taken: the date stored in the file's own metadata, not the file's modified time (inferred).

## Provenance
Stated by the user: job, name format, file types, copy to new folder, videos in local time, leave undated files untouched, success and drop signals. Inferred or assumed items are tagged above.
