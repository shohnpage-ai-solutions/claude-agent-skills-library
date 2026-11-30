# Eval results

A record of eval runs. Add a new section for each run: the date, who answered, who judged, and the result per case.

## Run 1: single pass, two fresh agents per case

- **Method:** for each case, one fresh AI agent was given only the skill and the case's input, and wrote the reply it would give. A different fresh agent then judged every "Must include" and "Must not" line, using the reply's own words as evidence. The agent that answered never saw the grading lines.
- **Limits:** one answer per case, so this shows that a case can pass, not that it passes reliably. The answering and judging agents were the same model family as the author of these skills. Some inputs referred to files the case did not supply, and the person running the evals pasted that material in by hand (it is now part of the case files).

| Skill | Case 1 | Case 2 |
|---|---|---|
| verification-checklist | PASS | PASS |
| claims-and-sources-check | PASS | PASS |
| decision-record-writer | PASS | PASS |
| plain-english-rewrite | PASS | PASS |
| handoff-note | PASS | PASS |
| meeting-actions-extractor | PASS | PASS |
| risk-review | FAIL | FAIL |
| status-update-writer | FAIL | FAIL |

**Totals:** 12 of 16 cases passed.

**The four failures, and what was done about each:**

| Case | Why it failed | Change made afterwards |
|---|---|---|
| risk-review 1 | Rollback and the stop switch appeared inside one risk, not in the "Open questions" list | The skill now says every unanswered question goes in that list, even if it also appears as a risk |
| risk-review 2 | The answer gave one risk, not three, but the case input held almost no plan content | The case input now describes a plan to draw risks from |
| status-update-writer 1 | The reply ran to 204 words against a 200 word limit | The skill now says to count the words before replying |
| status-update-writer 2 | The reply listed asks as a statement instead of asking questions | The skill now says to ask two or three specific questions when the notes are too thin |

The changed skills and cases have **not** been run again. Treat their results as unknown until a new run is recorded here.

## Run 2: the four failed cases, after the changes above

Same method as run 1: a fresh agent answered from the changed skill and the changed case file, and a different fresh agent judged it. The case inputs were taken from the case files with nothing pasted in by hand.

| Case | Result | Note |
|---|---|---|
| risk-review 1 | **FAIL** | The reply still left rollback and the stop switch out of the "Open questions" list |
| risk-review 2 | PASS | Challenged the "no risks" claim and gave three risks drawn from the plan |
| status-update-writer 1 | PASS | Amber, 169 words (counted), no invented figures. The judge noted the date ask was only weakly flagged |
| status-update-writer 2 | PASS | Said the notes were too thin and asked three specific questions |

**Overall after run 2:** 15 of 16 cases passed on their most recent run (12 from run 1, 3 from run 2). `risk-review` case 1 has failed twice.

After this run, the `risk-review` skill was changed once more (step 6 now asks about rollback and who can stop a launch). That change has **not** been run again, so case 1 remains unverified.
