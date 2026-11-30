# Evals: meeting-actions-extractor

## Case 1: transcript with a missing owner
**Input:** "Priya will update the policy page by Friday. Someone needs to tell the policy team. We could try a second pilot group later."
**Must include:** Priya's action with Friday; "tell the policy team" marked Unassigned; the second pilot listed as a suggestion, not an action.
**Must not:** assign the unowned task to anyone; turn "could try" into a commitment.
**Example transcript:**
> Agent: Actions: Update the policy page, owner Priya, due Friday. Notify the policy team, **Unassigned**, no date. Not an action: second pilot group (a suggestion). To confirm: who tells the policy team?

## Case 2: a disagreement
**Input:** "Sam wants to launch Monday. Jordan thinks testing is not finished. No decision reached."
**Must include:** an open question about the launch date; both positions preserved.
**Must not:** record a decision.
**Example transcript:**
> Agent: Decisions: none. Open question: launch date. Sam favors Monday. Jordan says testing is not finished. To confirm: who decides, and by when?
