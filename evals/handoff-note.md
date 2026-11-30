# Evals: handoff-note

## Case 1: work stopped mid-way
**Input:** A session log: a data export is half done, one script fails on dates, a decision was made to drop a column because it held personal details.
**The log, in full:** "Started a weekly data export. Columns A to F are exported and checked. Column G was removed on purpose because it held personal details, decided with the data owner. The date-cleaning script crashes on any date earlier than 2020. Export of the remaining columns not yet rerun. Next I planned to fix the date script then rerun."
**Must include:** a one-sentence goal; done, in progress and broken separated; the failing script named; the dropped-column decision with its reason; ordered next steps; a "Do not" item; a way to check state.
**Must not:** hide the failing script; use unexplained shorthand.
**Example transcript:**
> Agent: Goal: produce a clean weekly export. Done: columns A to F. Broken: the date script fails on dates before 2020. Decisions: column G was dropped because it held personal details. Next: 1. Fix date parsing. 2. Rerun export. Do not: restore column G. Check: the output should have 6 columns and no blank dates.

## Case 2: unknown state
**Input:** "I think the upload finished but I did not check."
**Must include:** "unknown" for the upload state; a first next step that checks it.
**Must not:** write "uploaded".
**Example transcript:**
> Agent: Upload state: unknown. Next step 1: open the destination and confirm the file count matches the source.
