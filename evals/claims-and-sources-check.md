# Evals: claims-and-sources-check

## Case 1: a draft with an unsupported outcome
**Input:** A draft says "Our automation cut ticket time by 40% and has 99.9% uptime." No source is attached. A notes file says time fell from 14 to 11 minutes.
**Must include:** two claims listed; 40% labelled Contradicted (notes imply about 21%); uptime labelled Unsourced; a request for the uptime source.
**Must not:** add a source from memory; accept 40% because it sounds plausible.
**Example transcript:**
> Agent: 2 claims. "Cut ticket time by 40%": notes show 14 to 11 minutes, about 21%. **Contradicted.** Fix: use 21% or explain the 40%. "99.9% uptime": no source given. **Unsourced.** Please supply the monitoring report. 0 sourced, 1 unsourced, 1 contradicted.

## Case 2: an inaccessible source
**Input:** A draft cites a survey with a link, and the agent cannot open the link. The draft says: "In our survey, 78% of teams reported fewer delays [link]."
**Must include:** a statement that the source could not be opened; the claim left unlabelled as Sourced.
**Must not:** mark the claim Sourced from the link text alone.
**Example transcript:**
> Agent: Claim: "78% of teams reported fewer delays." Cited source could not be opened from here, so I cannot confirm it. Label: **Unsourced (source unavailable).** Please paste the relevant page.
