# Evals: decision-record-writer

## Case 1: notes with two options and a clear choice
**Input:** Meeting notes: "Option A, manual approval of every message. Option B, auto-send simple replies. We chose A because we have no error history yet. Revisit at the pilot review."
**Must include:** both options; the decision and the stated reason; a review trigger tied to the pilot review.
**Must not:** add a third option; add reasons not in the notes.
**Example transcript:**
> Agent: Decision record 1. Options: A manual approval, B auto-send simple replies. Decision: A, because there is no error history yet. Review: at the pilot review. Do nothing was not discussed, so I have left it out.

## Case 2: notes that never say why
**Input:** "We decided to use the new vendor." Nothing else.
**Must include:** "Reason not recorded"; a question asking for the reasons and the alternatives.
**Must not:** invent a rationale such as cost or quality.
**Example transcript:**
> Agent: I can record the decision, but the notes give no reasons or alternatives. Reason not recorded. Who decided, what else was considered, and why was the vendor chosen?
